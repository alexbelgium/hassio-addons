#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if [ -d /config/addons_config ]; then
    rm -rf /config/addons_config
fi
