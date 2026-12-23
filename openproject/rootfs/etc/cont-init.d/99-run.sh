#!/usr/bin/env bashio

bashio::log.info "Starting OpenProject"

# OpenProject reads SECRET_KEY_BASE and refuses to start with a well-known value, such as the one
# of its own image. Use the add-on option, or else a random key kept in /data
known_keys='^(|addon_secret|OVERWRITE_ME|secret)$'
if [[ "${SECRET_KEY_BASE:-}" =~ $known_keys ]]; then
    SECRET_KEY_BASE="${OPENPROJECT_SECRET_KEY_BASE:-}"
    if [[ "$SECRET_KEY_BASE" =~ $known_keys ]]; then
        bashio::log.info "OPENPROJECT_SECRET_KEY_BASE is not set to a private value: using the random key in /data/secret_key_base"
        if [ ! -s /data/secret_key_base ]; then
            (umask 077 && openssl rand -hex 64 > /data/secret_key_base)
        fi
        SECRET_KEY_BASE="$(cat /data/secret_key_base)"
    fi
    export SECRET_KEY_BASE
fi

# Finish a database conversion (see below) that was stopped between its two moves
if [ ! -e /data/pg ] && [ -d /data/pg-old ] && [ -d /data/pg-next ]; then
    mv /data/pg-next /data/pg
fi

# Ensure persistence for PGDATA and asset folders
for folder in pg assets; do
    mkdir -p /data/"$folder"
    if [ -d /config/"$folder" ] && [ "$(ls -A /config/"$folder"/)" ]; then
        # Copy only if source is non-empty
        cp -rf /config/"$folder"/. /data/"$folder"/
        rm -rf /config/"$folder"
    fi
    chmod 700 /data/"$folder"
done

echo "Setting permissions"
mkdir -p /data/assets/files
chown -R postgres:postgres /data

cd /app || true

# OpenProject 18 stops on a database made by an older PostgreSQL. It runs on 15 and newer: keep
# using that version. Older ones are converted with OpenProject's own script, which copies the
# database to pg-next
if [ -s /data/pg/PG_VERSION ]; then
    PGVERSION="$(cat /data/pg/PG_VERSION)"
    if [ "$PGVERSION" -lt 15 ]; then
        bashio::log.warning "Converting the PostgreSQL $PGVERSION database to PostgreSQL 18. The old one is kept in /data/pg-old"
        rm -rf /data/pg-next
        install -d -o postgres -g postgres -m 700 /data/pg-next
        ./docker/prod/postgres-db-upgrade || bashio::exit.nok "The conversion failed, the old database was not changed"
        # PostgreSQL 18 refuses the md5 password stored by 13: store the image's fixed local password again
        echo "ALTER ROLE openproject PASSWORD 'openproject'" \
            | runuser -u postgres -- /usr/lib/postgresql/18/bin/postgres --single -D /data/pg-next postgres > /dev/null \
            || bashio::exit.nok "The conversion failed, the old database was not changed"
        mv /data/pg /data/pg-old
        mv /data/pg-next /data/pg
        PGVERSION="$(cat /data/pg/PG_VERSION)"
    fi
    export PGVERSION
    bashio::log.info "Using PostgreSQL $PGVERSION, the version of the existing database"
fi

exec ./docker/prod/entrypoint.sh ./docker/prod/supervisord
