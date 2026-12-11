#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#################
# NGINX SETTING #
#################
declare ingress_interface
declare ingress_port
declare ingress_entry

ingress_port=$(bashio::app.ingress_port)
ingress_interface=$(bashio::app.ip_address)
ingress_entry=$(bashio::app.ingress_entry)
sed -i "s/%%port%%/${ingress_port}/g" /etc/nginx/servers/ingress.conf
sed -i "s/%%interface%%/${ingress_interface}/g" /etc/nginx/servers/ingress.conf
sed -i "s|%%ingress_entry%%|${ingress_entry}|g" /etc/nginx/servers/ingress.conf

# The public URL is substituted into both nginx sites below
frontend_url="$(bashio::config 'SPARKY_FITNESS_FRONTEND_URL')"
if [[ ! "$frontend_url" =~ ^https?://[^/?#]+ ]]; then
    bashio::log.fatal "SPARKY_FITNESS_FRONTEND_URL must start with http:// or https:// (got '${frontend_url}')"
    exit 1
fi
frontend_origin="${BASH_REMATCH[0]}"
frontend_origin_sed="$(printf '%s' "$frontend_origin" | sed -e 's/[|&\\]/\\&/g')"
sed -i "s|%%frontend_origin%%|${frontend_origin_sed}|g" /etc/nginx/servers/ingress.conf

# Render the upstream frontend's site template the way its docker-entrypoint.sh does,
# with the backend on localhost and the port fixed to 3004 (the add-on's direct port)
frontend_url_sed="$(printf '%s' "$frontend_url" | sed -e 's/[|&\\]/\\&/g')"
sed -e "s|\${SPARKY_FITNESS_SERVER_HOST}|127.0.0.1|g" \
    -e "s|\${SPARKY_FITNESS_SERVER_PORT}|3010|g" \
    -e "s|\${NGINX_RATE_LIMIT}|${NGINX_RATE_LIMIT:-5r/s}|g" \
    -e "s|\${SPARKY_FITNESS_FRONTEND_URL}|${frontend_url_sed}|g" \
    -e "s|\${NGINX_LISTEN_PORT}|3004|g" \
    -e "s|\${NGINX_ACCESS_LOG}|off|g" \
    -e "s|\${NGINX_ERROR_LOG}|/proc/1/fd/1|g" \
    -e "s|\${NGINX_RESOLVER}|127.0.0.1|g" \
    /etc/nginx/templates/sparkyfitness.conf.template > /etc/nginx/servers/sparkyfitness.conf
# Same IPv4-only fallback as the upstream entrypoint
if [ ! -f /proc/net/if_inet6 ]; then
    sed -i '/listen \[::\]:/d' /etc/nginx/servers/sparkyfitness.conf
fi
# shellcheck disable=SC2016 # literal ${VAR} placeholders, not shell expansions
if grep -q '\${[A-Z_]*}' /etc/nginx/servers/sparkyfitness.conf; then
    bashio::log.fatal "Unrendered variable left in the upstream nginx template: $(grep -o '\${[A-Z_]*}' /etc/nginx/servers/sparkyfitness.conf | sort -u | tr '\n' ' ')"
    exit 1
fi
