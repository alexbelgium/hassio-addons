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

# Listen on IPv6 too when the host has it (the default is IPv4 only)
if [ -z "${LISTEN_HOST:-}" ] && [ -f /proc/net/if_inet6 ]; then
    printf '%s' "::" > /var/run/s6/container_environment/LISTEN_HOST
fi

# Allow Flask to read the Supervisor-generated .env
if [ -f /.env ]; then
    chown "$PUID":"$PGID" /.env
fi
