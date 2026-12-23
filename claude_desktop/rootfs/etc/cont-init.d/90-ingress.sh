#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Selkies serves the whole desktop, without a login unless PASSWORD is set, and cannot restrict
# who connects. So it listens on a Unix socket, and svc-ingress (nginx) publishes that on port
# 3000 for Home Assistant's ingress proxy only.
SELKIES_RUN=/etc/s6-overlay/s6-rc.d/svc-selkies/run
install -d -m 700 -o abc -g abc /run/selkies-web
sed -i -E 's|--port="\$\{CUSTOM_PORT:-3000\}"|--unix-socket=/run/selkies-web/web.sock|' "$SELKIES_RUN"
# With a port in its environment, Selkies would listen there too, open to every add-on
sed -i '/^unset CUSTOM_WS_PORT SELKIES_PORT$/d' "$SELKIES_RUN"
sed -i '/^# Start Selkies$/a unset CUSTOM_WS_PORT SELKIES_PORT' "$SELKIES_RUN"

# The HTTPS port answers every add-on as well, published or not: open it only when it is
# published, or protected by a password.
# shellcheck disable=SC2016
HTTPS_PORT='"${CUSTOM_HTTPS_PORT:-3001}"'
if ! bashio::config.has_value 'PASSWORD' && [[ -z "$(bashio::app.port 3001)" ]]; then
    HTTPS_PORT=0
    bashio::log.info "Port 3001 is closed: it opens when you publish it in the Network section, or set a PASSWORD"
fi
sed -i -E "s|--https-port=[^ ]+|--https-port=${HTTPS_PORT}|" "$SELKIES_RUN"
