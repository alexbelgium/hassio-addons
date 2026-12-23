#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

###############
# SSL SETTING #
###############
declare port
declare certfile
#declare ingress_interface
#declare ingress_port
declare keyfile

# General values
port=2205
sed -i "s|%%port%%|$port|g" /etc/nginx/servers/ssl.conf
sed -i "s|%%interface%%|$(bashio::app.ip_address)|g" /etc/nginx/servers/ssl.conf

# Ssl values
if bashio::config.true 'ssl'; then
    bashio::config.require.ssl
    certfile=$(bashio::config 'certfile')
    keyfile=$(bashio::config 'keyfile')
    sed -i "s|default_server|ssl|g" /etc/nginx/servers/ssl.conf
    sed -i "/proxy_params.conf/a ssl_certificate /ssl/$certfile;" /etc/nginx/servers/ssl.conf
    sed -i "/proxy_params.conf/a ssl_certificate_key /ssl/$keyfile;" /etc/nginx/servers/ssl.conf
    bashio::log.info "Ssl enabled, please use https for connection. UI is at https://YOURIP:$(bashio::app.port 2205)/ubooquity ; admin is at https://YOURIP:$(bashio::app.port 2206)/ubooquity/admin"
fi

# nginx does not start with an IPv6 address on a host without IPv6
[ -f /proc/net/if_inet6 ] || sed -i '/listen \[::\]/d' /etc/nginx/servers/ssl.conf
