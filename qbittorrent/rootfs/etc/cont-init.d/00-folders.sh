#!/usr/bin/with-contenv bashio
# shellcheck shell=bash

mkdir -p /config/qBittorrent
mkdir -p /config/wireguard
mkdir -p /config/openvpn

MIGRATED=""x

if [ -f /config/qBittorrent/lockfile ]; then
    rm /config/qBittorrent/lockfile
fi

# Move config
if [ -f /config/qBittorrent/config/qBittorrent.conf ]; then
    mv /config/qBittorrent/config/* /config/qBittorrent/ || true
    mv /config/qBittorrent/data/* /config/qBittorrent/ || true
    rm -r /config/qBittorrent/config || true
    rm -r /config/qBittorrent/data || true
    MIGRATED=true
fi

# Reboot post migration
if [[ "$MIGRATED" == "true" ]]; then
    bashio::log.warning "Options were changed, restarting the addon"
    sleep 5
    bashio::app.restart
fi
