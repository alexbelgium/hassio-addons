#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#####################
# Autodiscover mqtt #
#####################

if bashio::config.true 'mqtt_autodiscover'; then
    bashio::log.info "mqtt_autodiscover is defined in options, attempting autodiscovery..."
    # Check if available
    if ! bashio::services.available "mqtt"; then bashio::exit.nok "No internal MQTT service found. Please install Mosquitto broker"; fi
    # Get variables
    bashio::log.info "... MQTT service found, fetching server detail (you can enter those manually in your config file) ..."
    MQTT_HOST=$(bashio::services mqtt "host")
    export MQTT_HOST
    MQTT_PORT=$(bashio::services mqtt "port")
    export MQTT_PORT
    MQTT_SSL=$(bashio::services mqtt "ssl")
    export MQTT_SSL
    MQTT_USERNAME=$(bashio::services mqtt "username")
    export MQTT_USERNAME
    MQTT_PASSWORD=$(bashio::services mqtt "password")
    export MQTT_PASSWORD

    # Export variables
    # gazpar2mqtt reads MQTT_BROKER; the app is started by cont-init.d/99-run.sh
    # Values are written shell-quoted to a file that 99-run.sh sources, so they are passed unchanged
    : > /.mqtt_autodiscover.env
    for variables in "MQTT_HOST=$MQTT_HOST" "MQTT_BROKER=$MQTT_HOST" "MQTT_PORT=$MQTT_PORT" "MQTT_SSL=$MQTT_SSL" "MQTT_USERNAME=$MQTT_USERNAME" "MQTT_PASSWORD=$MQTT_PASSWORD"; do
        printf 'export %s=%q\n' "${variables%%=*}" "${variables#*=}" >> /.mqtt_autodiscover.env
        # Log
        if [[ "$variables" == MQTT_PASSWORD=* ]]; then
            bashio::log.blue "MQTT_PASSWORD=********"
        else
            bashio::log.blue "$variables"
        fi
    done
    chmod 600 /.mqtt_autodiscover.env
    sed -i "1a . /.mqtt_autodiscover.env" /etc/cont-init.d/99-run.sh
fi
