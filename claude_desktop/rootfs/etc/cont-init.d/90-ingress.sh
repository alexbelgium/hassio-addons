#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Selkies listens on this socket (see the Dockerfile), which svc-ingress publishes for ingress only
install -d -m 700 -o abc -g abc /run/selkies-web

# The HTTPS port answers every add-on, published or not: open it only when it is published, or
# protected by a password.
if bashio::config.has_value 'PASSWORD' || [[ -n "$(bashio::app.port 3001)" ]]; then
    # shellcheck disable=SC2016
    sed -i 's|--https-port=0|--https-port="${CUSTOM_HTTPS_PORT:-3001}"|' /etc/s6-overlay/s6-rc.d/svc-selkies/run
else
    bashio::log.info "Port 3001 is closed: it opens when you publish it in the Network section, or set a PASSWORD"
fi
