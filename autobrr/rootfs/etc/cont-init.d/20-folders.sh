#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if [ ! -d /data/autobrr ]; then
    echo "Creating /data/autobrr"
    mkdir -p /data/autobrr
    chown -R "$(bashio::config "PUID"):$(bashio::config "PGID")" /data/autobrr
fi
