#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Define user
PUID=$(bashio::config "PUID")
PGID=$(bashio::config "PGID")

# Check data location
LOCATION="/config"

# Check structure
mkdir -p "$LOCATION"
chown -R "$PUID":"$PGID" "$LOCATION"
chmod -R 755 "$LOCATION"

# Allow Flask to read the Supervisor-generated .env
if [ -f /.env ]; then
    chown "$PUID":"$PGID" /.env
fi
