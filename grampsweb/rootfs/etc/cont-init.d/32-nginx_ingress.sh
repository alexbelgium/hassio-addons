#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#################
# NGINX SETTING #
#################
ingress_port=$(bashio::app.ingress_port)

if [ -n "$ingress_port" ]; then
    sed -i \
        -e "s|%%ingress_port%%|${ingress_port}|g" \
        -e "s|%%interface%%|$(bashio::app.ip_address)|g" \
        -e "s|%%ingress_entry%%|$(bashio::app.ingress_entry)|g" \
        /etc/nginx/servers/ingress.conf
else
    # Run without the Supervisor: keep the direct port only
    rm -f /etc/nginx/servers/ingress.conf
fi
