#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if [ ! -d /share/music ]; then
    echo "Creating /share/music"
    mkdir -p /share/music
    chown -R "$PUID:$PGID" /share/music
fi

if [ ! -d /share/downloads ]; then
    echo "Creating /share/downloads"
    mkdir -p /share/downloads
    chown -R "$PUID:$PGID" /share/downloads
fi

if [ -d /config/addons_config ]; then
    rm -rf /config/addons_config
fi
