#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

####################
# Migrate database #
####################

# Legacy path
if [ -d /config/addons_config/calibre ]; then rm -r /config/addons_config/calibre; fi
mkdir -p /config/addons_config/calibre
ln -s "/config/Calibre Library" "/config/addons_config/calibre/"
chmod -R 777 /config/addons_config
