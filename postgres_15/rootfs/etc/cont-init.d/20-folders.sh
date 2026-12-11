#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Migration
if [ -d /data/database ]; then
    bashio::log.warning "Database migrated to /config"
    mv /data/database /config
fi

# touch sql file
touch /setup_postgres.sql
chmod 755 /setup_postgres.sql
