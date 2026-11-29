#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#############################################
# Prepare persistent storage under /config  #
#############################################

# Zoraxy stores its database, configuration, logs and plugins relative to its
# working directory, which /usr/local/sbin/zoraxy sets to /config (mapped to
# app_config) so the data survives add-on updates.
mkdir -p /config /config/plugin /config/conf /config/log /config/tmp /config/zerotier

# The upstream entrypoint hardcodes this path for the ZeroTier identity
ln -sfn /config/zerotier /opt/zoraxy/config/zerotier

bashio::log.info "Zoraxy data directory: /config"
