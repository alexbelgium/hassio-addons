#!/bin/bash

if [ ! -d /share/downloads ]; then
    echo "Creating /share/downloads"
    mkdir -p /share/downloads
    chown -R "$PUID:$PGID" /share/downloads
fi

if [ ! -d /config/Jackett ]; then
    echo "Creating /config/Jackett"
    mkdir -p /config/Jackett
    chown -R "$PUID:$PGID" /config/Jackett
fi
