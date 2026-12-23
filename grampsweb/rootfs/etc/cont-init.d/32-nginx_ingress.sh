#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#################
# NGINX SETTING #
#################
sed -i \
    -e "s|%%ingress_port%%|$(bashio::app.ingress_port)|g" \
    -e "s|%%interface%%|$(bashio::app.ip_address)|g" \
    -e "s|%%ingress_entry%%|$(bashio::app.ingress_entry)|g" \
    /etc/nginx/servers/ingress.conf
