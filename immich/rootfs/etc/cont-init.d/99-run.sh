#!/usr/bin/env bashio
# shellcheck shell=bash
# shellcheck disable=SC2155,SC2016
set -e

# Function to export options from JSON to env variables
export_options() {
    local json_source="/data/options.json"
    bashio::log.info "Exporting addon options from ${json_source}"

    # WARNING: Exporting all keys can cause trouble if your config contains unsafe or untrusted keys!
    mapfile -t keys < <(jq -r 'keys[]' "${json_source}")
    for key in "${keys[@]}"; do
        local value
        value=$(jq -r ".${key}" "${json_source}")
        if bashio::config.false "verbose" || [[ "${key}" == "env_vars" || "${key,,}" =~ pass|token|secret|apikey|api_key|private|pwd|key ]]; then
            bashio::log.blue "${key}=******"
        else
            bashio::log.blue "${key}='${value}'"
        fi
        export "${key}=${value}"
    done
}

# Function to check and adjust DB_HOSTNAME if necessary
check_db_hostname() {
    if [[ "${DB_HOSTNAME}" == "homeassistant.local" ]]; then
        local host_ip
        host_ip=$(bashio::network.ipv4_address)
        host_ip=${host_ip%/*}
        export DB_HOSTNAME="$host_ip"
        bashio::log.warning "DB_HOSTNAME was set to homeassistant.local. Using detected IP: $DB_HOSTNAME"
    fi

    if ! ping -c 1 -W 3 "$DB_HOSTNAME" > /dev/null 2>&1; then
        bashio::log.warning "------------------------------------"
        bashio::log.warning "DB_HOSTNAME ($DB_HOSTNAME) is not reachable."
        bashio::log.warning "Please set it to the IP address of your database."
        bashio::log.warning "The addon will stop until this is fixed."
        bashio::log.warning "------------------------------------"
        sleep 30
        bashio::app.stop
    else
        echo "$DB_HOSTNAME is reachable."
    fi
}

# The database can still be starting, or being upgraded, when the host boots or both add-ons are
# updated. Immich cannot run without it, and starting anyway would skip the setup below, including
# the machine learning setting saved in the database
wait_for_database() {
    until pg_isready -q -h "$DB_HOSTNAME" -p "$DB_PORT"; do
        bashio::log.warning "Waiting for the database at $DB_HOSTNAME:$DB_PORT, which does not answer yet"
        sleep 10
    done
}

# Function to migrate internal database to external storage if needed
migrate_database() {
    if [ -f /share/postgresql_immich.tar.gz ]; then
        bashio::log.warning "Previous database export found at /share/postgresql_immich.tar.gz"
    elif [ -d /data/postgresql ]; then
        bashio::log.warning "Internal Postgres database detected. Migrating to /share/postgresql_immich.tar.gz"
        tar -zcvf /share/postgresql_immich.tar.gz /data/postgresql
        rm -rf /data/postgresql
    fi
}

# Function to validate required configuration values
validate_config() {
    local missing=false
    for var in DB_USERNAME DB_HOSTNAME DB_PASSWORD DB_DATABASE_NAME DB_PORT JWT_SECRET; do
        if ! bashio::config.has_value "${var}"; then
            bashio::log.error "Missing required configuration: ${var}"
            missing=true
        fi
    done
    if [ "$missing" = true ]; then
        bashio::exit.nok "Please ensure all required options are set."
    fi
}

# Function to export DB variables to s6 environment if applicable
export_db_env() {
    if [ -d /var/run/s6/container_environment ]; then
        for var in DB_USERNAME DB_PASSWORD DB_DATABASE_NAME DB_PORT DB_HOSTNAME JWT_SECRET; do
            if [ -n "${!var:-}" ]; then
                printf "%s" "${!var}" > "/var/run/s6/container_environment/${var}"
            fi
        done
    fi
}

# Function to set up the root user with a secure password
setup_root_user() {
    # Generate DB_ROOT_PASSWORD if not set (12-character alphanumeric).
    if bashio::config.has_value "DB_ROOT_PASSWORD"; then
        export DB_ROOT_PASSWORD="$(bashio::config 'DB_ROOT_PASSWORD')"
    else
        bashio::log.warning "DB_ROOT_PASSWORD not set. Generating a random 12-character alphanumeric password and storing it in the addon options."
        export DB_ROOT_PASSWORD="$(tr -dc 'A-Za-z0-9' < /dev/urandom | head -c12)"
        bashio::app.option "DB_ROOT_PASSWORD" "${DB_ROOT_PASSWORD}"

        # Store generated password in the s6 environment if available
        if [ -d /var/run/s6/container_environment ]; then
            printf "%s" "${DB_ROOT_PASSWORD}" > "/var/run/s6/container_environment/DB_ROOT_PASSWORD"
        fi
    fi

    # Check if the root user exists.
    if ! psql "postgres://${DB_USERNAME_URI}:${DB_PASSWORD_URI}@${DB_HOSTNAME}:${DB_PORT}" -tAc "SELECT 1 FROM pg_roles WHERE rolname='root'" | grep -q 1; then
        bashio::log.info "Root user does not exist. Creating root user with DB_ROOT_PASSWORD..."
        local root_password_sql="${DB_ROOT_PASSWORD//\'/\'\'}"
        psql "postgres://${DB_USERNAME_URI}:${DB_PASSWORD_URI}@${DB_HOSTNAME}:${DB_PORT}" << EOF
CREATE ROLE root WITH LOGIN SUPERUSER CREATEDB CREATEROLE PASSWORD '${root_password_sql}';
EOF
    else
        bashio::log.info "Root user exists with a non-default password. No migration needed."
    fi
}

# Function to set up the database
setup_database() {
    bashio::log.info "Setting up external PostgreSQL database..."

    # Create the database if it does not exist
    if ! psql "postgres://${DB_USERNAME_URI}:${DB_PASSWORD_URI}@${DB_HOSTNAME}:${DB_PORT}/postgres" -tAc \
        "SELECT 1 FROM pg_database WHERE datname='${DB_DATABASE_NAME}';" | grep -q 1; then
        bashio::log.info "Database does not exist. Creating it now..."
        psql "postgres://${DB_USERNAME_URI}:${DB_PASSWORD_URI}@${DB_HOSTNAME}:${DB_PORT}" << EOF
CREATE DATABASE ${DB_DATABASE_NAME};
EOF
    else
        bashio::log.info "Database ${DB_DATABASE_NAME} already exists. Ensuring it is configured correctly."
    fi

    # Ensure the user exists and update its password
    local db_password_sql="${DB_PASSWORD//\'/\'\'}"
    psql "postgres://${DB_USERNAME_URI}:${DB_PASSWORD_URI}@${DB_HOSTNAME}:${DB_PORT}" << EOF
DO \$\$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = '${DB_USERNAME}') THEN
        CREATE USER ${DB_USERNAME} WITH ENCRYPTED PASSWORD '${db_password_sql}';
    ELSE
        ALTER USER ${DB_USERNAME} WITH ENCRYPTED PASSWORD '${db_password_sql}';
    END IF;
END
\$\$;
EOF

    # Ensure the user has full privileges on the database
    psql "postgres://${DB_USERNAME_URI}:${DB_PASSWORD_URI}@${DB_HOSTNAME}:${DB_PORT}" << EOF
GRANT ALL PRIVILEGES ON DATABASE ${DB_DATABASE_NAME} TO ${DB_USERNAME};
EOF

    bashio::log.info "Database setup completed successfully."
}

# Function to check if the vectors (pgvecto.rs) extension is available on the server
check_vector_extension() {
    echo "Checking if 'vectors' extension is available for database '${DB_DATABASE_NAME}'..."
    RESULT=$(psql "postgres://$DB_USERNAME_URI:$DB_PASSWORD_URI@$DB_HOSTNAME:$DB_PORT/${DB_DATABASE_NAME}" -tAc "SELECT 1 FROM pg_available_extensions WHERE name = 'vectors';")
    if [[ "$RESULT" == "1" ]]; then
        echo "✅ 'vectors' extension is available."
        return 0
    else
        bashio::log.warning "❌ 'vectors' extension is NOT available."
        return 1
    fi
}

# Function to check if the VectorChord (vchord) extension, 0.4 or newer, is available on the server.
# Uses pg_available_extensions (whether the extension CAN be created) rather than
# pg_extension (whether it has already been created), since Immich creates the extension
# itself on first startup; checking pg_extension would false-warn on every fresh install.
check_vchord_extension() {
    echo "Checking if 'vchord' extension is available for database '${DB_DATABASE_NAME}'..."
    RESULT=$(psql "postgres://$DB_USERNAME_URI:$DB_PASSWORD_URI@$DB_HOSTNAME:$DB_PORT/${DB_DATABASE_NAME}" -tAc "SELECT 1 FROM pg_available_extensions WHERE name = 'vchord' AND string_to_array(default_version, '.')::int[] >= '{0,4}';")
    if [[ "$RESULT" == "1" ]]; then
        echo "✅ 'vchord' extension is available."
        return 0
    else
        bashio::log.warning "❌ 'vchord' extension 0.4 or newer is NOT available."
        return 1
    fi
}

# Immich v4 lets environment variables override its config file and the settings saved in its web
# UI, and the base image sets one when none is given: the local machine learning URL, or machine
# learning off in noml. Pass the existing setting on instead, so a remote server keeps working.
keep_ml_setting() {
    local key="urls" value=""
    [ -d /etc/s6-overlay/s6-rc.d/svc-machine-learning ] || key="enabled"
    local var="IMMICH_CONFIG_MACHINE_LEARNING_${key^^}"
    local old_var="IMMICH_MACHINE_LEARNING_${key^^}"
    old_var="${old_var%S}"
    if [ -n "${!var:-}${!old_var:-}" ] || [ ! -d /var/run/s6/container_environment ]; then return 0; fi

    # Same order as Immich: the config file (JSON or YAML) first, then the database
    if [ -n "${IMMICH_CONFIG_FILE:-}" ]; then
        value=$(/usr/bin/python3 -c 'import json, sys, yaml; print(json.dumps(yaml.safe_load(open(sys.argv[1]))["machineLearning"][sys.argv[2]]))' \
            "$IMMICH_CONFIG_FILE" "$key" 2> /dev/null) || true
    fi
    # The table does not exist yet on a new installation
    if [ -z "$value" ]; then
        value=$(psql "postgres://$DB_USERNAME_URI:$DB_PASSWORD_URI@$DB_HOSTNAME:$DB_PORT/${DB_DATABASE_NAME}" -tAc \
            "SELECT value->'machineLearning'->'${key}' FROM system_metadata WHERE key = 'system-config';" 2> /dev/null) || true
    fi
    if [ -n "$value" ]; then
        bashio::log.info "Keeping the existing machine learning setting (${key})"
        printf "%s" "$value" > "/var/run/s6/container_environment/${var}"
    fi
}

# The base image makes Immich listen on IPv4 only, while Supervisor gives add-ons an IPv6 address too:
# connections to an IPv6 address of the host are then refused (#3377). "::" serves both, but only
# works when IPv6 is on, which its start check needs on the loopback interface
listen_on_ipv6() {
    if [ -z "${SERVER_HOST:-}" ] && [ -d /var/run/s6/container_environment ] && grep -q " lo$" /proc/net/if_inet6 2> /dev/null; then
        printf "::" > /var/run/s6/container_environment/SERVER_HOST
    fi
}

#########################
# Main script execution #
#########################

export_options
validate_config

if [ "$(bashio::config 'DB_PASSWORD')" = "homeassistant" ]; then
    bashio::log.warning "SECURITY RISK: the Immich database password is still the default (homeassistant)."
    bashio::log.warning "If the database is reachable from your network, anyone can read or change your Immich data."
    bashio::log.warning "Set a new DB_PASSWORD in the add-on options (it must match your Postgres server)."
fi
# Always reload DB config from options (to ensure up-to-date values after export)
export DB_USERNAME="$(bashio::config 'DB_USERNAME')"
export DB_PASSWORD="$(bashio::config 'DB_PASSWORD')"
export DB_DATABASE_NAME="$(bashio::config 'DB_DATABASE_NAME')"
export DB_PORT="$(bashio::config 'DB_PORT')"
export JWT_SECRET="$(bashio::config 'JWT_SECRET')"
export DB_HOSTNAME="$(bashio::config 'DB_HOSTNAME')"

# libpq percent-decodes the userinfo part of a postgres:// URI, so credentials
# containing reserved characters (% @ / : ? #) are misread and every psql call
# below fails with "password authentication failed". Encode them once here and
# use the encoded copies in URIs only - the app itself still gets the raw value
# through export_db_env. Same approach as the postgres_15/postgres_17 addons.
export DB_USERNAME_URI="$(jq -rn --arg x "$DB_USERNAME" '$x|@uri')"
export DB_PASSWORD_URI="$(jq -rn --arg x "$DB_PASSWORD" '$x|@uri')"

if bashio::config.true 'VIPS_NOVECTOR'; then
    export VIPS_NOVECTOR="1"
fi

listen_on_ipv6
check_db_hostname
wait_for_database
migrate_database
export_db_env
setup_root_user
setup_database
keep_ml_setting

# Immich v4 requires the VectorChord ('vchord') extension, version 0.4 or newer. Warn
# (non-fatally) when the external database does not expose it, so users get a
# clear diagnostic instead of an opaque Immich startup failure. Immich creates and validates the
# extension itself, so we never stop the addon here.
if ! check_vchord_extension; then
    bashio::log.warning "------------------------------------------------------------"
    bashio::log.warning "Immich v4 requires the VectorChord ('vchord') PostgreSQL extension, 0.4 or newer."
    bashio::log.warning "Use the 'Postgres 15'/'Postgres latest' add-ons from this repository,"
    bashio::log.warning "or another VectorChord-capable PostgreSQL image."
    bashio::log.warning "Immich will attempt to create the extension itself on startup."
    bashio::log.warning "Migration guide: https://immich.app/blog/v4-migration"
    bashio::log.warning "------------------------------------------------------------"
fi
