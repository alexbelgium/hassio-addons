#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#################
# NGINX SETTING #
#################

declare ingress_interface
declare ingress_port

ingress_port="$(bashio::app.ingress_port)"
ingress_interface="$(bashio::app.ip_address)"
ingress_entry="$(bashio::app.ingress_entry)"

sed -i \
    -e "s|proxy_pass http://api|proxy_pass http://127.0.0.1|g" \
    -e "s|proxy_pass http://icecast|proxy_pass http://127.0.0.1|g" \
    /etc/nginx/servers/nginx.conf

if ! [[ "${ingress_port}" =~ ^[0-9]+$ ]] || [[ "${ingress_port}" -le 0 ]]; then
    bashio::log.info "Ingress not active, disabling nginx service"
    touch /run/nginx-disabled
    exit 0
fi

# Build the ingress server from the server block ONLY. Both files in
# servers/ are included into one http context, so http-level directives
# (map, limit_req_zone, ...) must stay declared once, in nginx.conf — a
# duplicated limit_req_zone is a fatal "already bound" error and nginx
# never starts (502 on every page). Upstream keeps all http-level
# directives above its single column-0 "server {".
sed -n '/^server {/,$p' /etc/nginx/servers/nginx.conf > /etc/nginx/servers/ingress.conf
sed -i \
    -e '/listen \[::\]/d' \
    -e "s|listen 80;|listen ${ingress_interface}:${ingress_port} default_server;|g" \
    -e "/index index.html;/a\\    include /etc/nginx/includes/ingress_params.conf;" \
    -e 's|^[[:space:]]*add_header X|#&|g' \
    -e 's|^[[:space:]]*add_header Content-Security-Policy|#&|g' \
    /etc/nginx/servers/ingress.conf

sed -i "s#%%ingress_entry%%#${ingress_entry}#g" /etc/nginx/includes/ingress_params.conf

# Listen on IPv6 too on the direct port.
# nginx does not start with an IPv6 address on a host without IPv6
if [ -f /proc/net/if_inet6 ] && ! grep -q 'listen \[::\]' /etc/nginx/servers/nginx.conf; then
    sed -i 's/^ *listen 80;/&\n    listen [::]:80;/' /etc/nginx/servers/nginx.conf
fi
