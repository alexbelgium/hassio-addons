#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# nginx Path
NGINX_CONFIG=/etc/nginx/sites-available/ingress.conf
SUBFOLDER="$(bashio::app.ingress_entry)/"

# linuxserver baseimage-selkies >= 2.3 no longer ships nginx or /defaults/default.conf:
# Selkies serves the web client itself on CUSTOM_PORT (http) and CUSTOM_HTTPS_PORT (https).
# Point Selkies' http listener at the ingress port instead of rewriting an nginx config.
if [ ! -f /defaults/default.conf ]; then
    INGRESS_PORT="$(bashio::app.ingress_port)"
    for envdir in /run/s6/container_environment /var/run/s6/container_environment; do
        if [ -d "$envdir" ]; then
            printf '%s' "$INGRESS_PORT" > "$envdir/CUSTOM_PORT"
        fi
    done
    bashio::log.info "Selkies without nginx detected: serving ingress directly on port ${INGRESS_PORT}"
    exit 0
fi

# Copy template
cp /defaults/default.conf "${NGINX_CONFIG}"
# Remove ssl part
awk -v n=4 '/server/{n--}; n > 0' "${NGINX_CONFIG}" > tmpfile
mv tmpfile "${NGINX_CONFIG}"

# Remove ipv6
sed -i '/listen \[::\]/d' "${NGINX_CONFIG}"
# Add ingress parameters
sed -i "s|3000|$(bashio::app.ingress_port)|g" "${NGINX_CONFIG}"
sed -i "s|CWS|8082|g" "${NGINX_CONFIG}"
sed -i '/proxy_buffering/a proxy_set_header Accept-Encoding "";' "${NGINX_CONFIG}"
sed -i '/proxy_buffering/a sub_filter_once off;' "${NGINX_CONFIG}"
sed -i '/proxy_buffering/a sub_filter_types *;' "${NGINX_CONFIG}"
sed -i '/proxy_buffering/a sub_filter "vnc/index.html?autoconnect" "vnc/index.html?path=%%path%%websockify?autoconnect";' "${NGINX_CONFIG}"
sed -i "s|location SUBFOLDER|location /|g" "${NGINX_CONFIG}"
sed -i "s|%%path%%|${SUBFOLDER}|g" "${NGINX_CONFIG}"
sed -i "s|SUBFOLDER|${SUBFOLDER}|g" "${NGINX_CONFIG}"

# Enable ingress
cp "${NGINX_CONFIG}" /etc/nginx/sites-enabled

# Expose Chrome devtools only when its port is mapped (Supervisor only: the
# standalone shim reports every port as mapped)
if bashio::supervisor.ping 2>/dev/null && [[ -n "$(bashio::app.port "9221")" ]]; then
    cp /etc/nginx/sites-available/devtools.conf /etc/nginx/sites-enabled
fi
