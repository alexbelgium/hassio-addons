#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# The scripts below need this file, but upstream only creates it after them
if [ ! -s /config/preferences.json ]; then
    cp /defaults/preferences.json /config/preferences.json
fi
