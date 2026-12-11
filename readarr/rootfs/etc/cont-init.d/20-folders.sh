#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if [ ! -d /share/storage/ebook ]; then
    echo "Creating /share/storage/ebook"
    mkdir -p /share/storage/ebook
    chown -R "$PUID:$PGID" /share/storage/ebook
fi

if [ ! -d /share/downloads ]; then
    echo "Creating /share/downloads"
    mkdir -p /share/downloads
    chown -R "$PUID:$PGID" /share/downloads
fi

if [ -d /config/addons_config ]; then
    rm -rf /config/addons_config
fi

if [ -d /config/readarr ]; then
    mv /config/readarr/{.,}* /config/ || true
    rmdir /config/readarr || true
fi
