#!/usr/bin/env bashio
# shellcheck shell=bash
set -e

if [[ "$(bashio::config "CONFIG_LOCATION")" == *"/addons_config/fireflyiii_data_importer"* ]]; then
    bashio::log.warning "Reset CONFIG_LOCATION to /config"
    bashio::app.option "CONFIG_LOCATION" "/config"
    bashio::app.restart
fi

CONFIGSOURCE="$(bashio::config "CONFIG_LOCATION")"

# Create directory
mkdir -p "$CONFIGSOURCE"/import_files
mkdir -p "$CONFIGSOURCE"/configurations

# Make sure permissions are right
chown -R "www-data:www-data" "$CONFIGSOURCE"
chmod -R 755 "$CONFIGSOURCE"
