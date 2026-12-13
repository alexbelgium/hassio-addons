#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Remove empty config file
if [ ! -s /config/preferences.json ]; then
    rm /config/preferences.json || true
fi
