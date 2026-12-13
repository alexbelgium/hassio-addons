#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if [ "$(bashio::config 'WebuiPass')" = "homeassistant123" ]; then
    bashio::log.warning "SECURITY RISK: the FlexGet web UI password is still the default (homeassistant123)."
    bashio::log.warning "Anyone who can reach port 5050 can log in and change tasks, which can run commands."
    bashio::log.warning "Set a new WebuiPass in the add-on options."
fi
