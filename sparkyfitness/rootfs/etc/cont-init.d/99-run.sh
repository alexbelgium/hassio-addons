#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if bashio::config.true 'USE_EXTERNAL_DB'; then
    bashio::log.info "USE_EXTERNAL_DB enabled: not starting the bundled PostgreSQL"
    exit 0
fi

PGDATA=/config/postgres
DB_PASS="$(bashio::config 'SPARKY_FITNESS_DB_PASSWORD')"
if [ -z "$DB_PASS" ]; then
    DB_PASS="$(cat /config/secrets/SPARKY_FITNESS_DB_PASSWORD)"
fi

mkdir -p "$PGDATA" /run/postgresql
chown postgres:postgres "$PGDATA" /run/postgresql
chmod 0700 "$PGDATA"

if [ ! -s "$PGDATA/PG_VERSION" ]; then
    bashio::log.info "Initializing the PostgreSQL data directory in ${PGDATA}"
    # Local socket: trust (bootstrap below). TCP: password, as the server uses.
    su postgres -s /bin/sh -c "initdb -D '$PGDATA' --encoding=UTF8 --locale=C --auth-local=trust --auth-host=scram-sha-256"
fi

bashio::log.info "Starting PostgreSQL on 127.0.0.1:5432"
su postgres -s /bin/sh -c "postgres -D '$PGDATA' -c listen_addresses=127.0.0.1 -c unix_socket_directories=/run/postgresql" &

for _ in $(seq 1 60); do
    pg_isready -q -h /run/postgresql -U postgres && break
    sleep 2
done
if ! pg_isready -q -h /run/postgresql -U postgres; then
    bashio::log.fatal "PostgreSQL did not become ready within 120s"
    exit 1
fi

# Owner role: CREATEROLE lets the server create its sparky_app role, and it must
# not be a superuser or SparkyFitness refuses to restore backups
esc_pass="${DB_PASS//\'/\'\'}"
psql_admin() { psql -v ON_ERROR_STOP=1 -h /run/postgresql -U postgres -tAc "$1"; }
if [ "$(psql_admin "SELECT 1 FROM pg_roles WHERE rolname = 'sparky'")" = "1" ]; then
    psql_admin "ALTER ROLE sparky WITH LOGIN CREATEROLE NOSUPERUSER PASSWORD '${esc_pass}'" > /dev/null
else
    psql_admin "CREATE ROLE sparky WITH LOGIN CREATEROLE NOSUPERUSER PASSWORD '${esc_pass}'" > /dev/null
fi
if [ "$(psql_admin "SELECT 1 FROM pg_database WHERE datname = 'sparkyfitness_db'")" != "1" ]; then
    psql_admin "CREATE DATABASE sparkyfitness_db OWNER sparky" > /dev/null
fi
bashio::log.info "PostgreSQL ready"
