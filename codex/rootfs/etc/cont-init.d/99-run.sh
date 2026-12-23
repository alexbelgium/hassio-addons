#!/usr/bin/env bashio
# shellcheck shell=bash

############
# TIMEZONE #
############

if bashio::config.has_value 'TZ'; then
    TIMEZONE=$(bashio::config 'TZ')
    bashio::log.info "Setting timezone to $TIMEZONE"
    if [ -f /usr/share/zoneinfo/"$TIMEZONE" ]; then
        ln -snf /usr/share/zoneinfo/"$TIMEZONE" /etc/localtime
        echo "$TIMEZONE" > /etc/timezone
    else
        bashio::log.fatal "$TIMEZONE not found, are you sure it is a valid timezone?"
    fi
fi

#################
# NGINX SETTING #
#################

#declare port
#declare certfile
declare ingress_interface
declare ingress_port
#declare keyfile

FB_BASEURL="$(bashio::app.ingress_entry)"
export FB_BASEURL

declare ADDON_PROTOCOL=http
# Generate Ingress configuration
if bashio::config.true 'ssl'; then
    ADDON_PROTOCOL=https
fi

#port=$(bashio::app.port 80)
ingress_port=$(bashio::app.ingress_port)
ingress_interface=$(bashio::app.ip_address)
sed -i "s|%%protocol%%|${ADDON_PROTOCOL}|g" /etc/nginx/servers/ingress.conf
sed -i "s|%%port%%|${ingress_port}|g" /etc/nginx/servers/ingress.conf
sed -i "s|%%interface%%|${ingress_interface}|g" /etc/nginx/servers/ingress.conf
sed -i "s|%%subpath%%|${FB_BASEURL}/|g" /etc/nginx/servers/ingress.conf
mkdir -p /var/log/nginx && touch /var/log/nginx/error.log

# Codex builds its urls below the ingress path
export GRANIAN_URL_PATH_PREFIX="$FB_BASEURL"

# Listen on IPv6 too when the host has it (the default is IPv4 only)
if [ -f /proc/net/if_inet6 ]; then
    export GRANIAN_HOST="${GRANIAN_HOST:-::}"
fi

# Extra browser addresses from which Codex accepts changes
CODEX_CSRF_TRUSTED_ORIGINS="$(bashio::config 'csrf_allowed')"
export CODEX_CSRF_TRUSTED_ORIGINS

##############
# LAUNCH APP #
##############

bashio::log.warning "Default password admin:admin..."
bashio::log.info "Starting..."

codex &
true

bashio::net.wait_for 9810 localhost 900 || true
bashio::log.info "Started !"
exec nginx
