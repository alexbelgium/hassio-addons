#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

if bashio::config.true 'use_own_certs'; then
    bashio::log.green "Using referenced ssl certificates to connect with https. Please remember to open the ssl port in the addon options"
    CERTFILE="$(bashio::config 'certfile')"
    KEYFILE="$(bashio::config 'keyfile')"
    NGINX_CONFIG="/defaults/default.conf"

    #Check if files exist
    echo "... checking if referenced files exist"
    if [ -f /ssl/"$CERTFILE" ] && [ -f /ssl/"$KEYFILE" ]; then
        if [ -f "$NGINX_CONFIG" ]; then
            # Add ssl file
            sed -i "s|/config/ssl/cert.pem|/ssl/$CERTFILE|g" "$NGINX_CONFIG"
            sed -i "s|/config/ssl/cert.key|/ssl/$KEYFILE|g" "$NGINX_CONFIG"
        else
            # Selkies >= 2.3 (no nginx) serves https itself from /config/ssl/cert.pem and cert.key
            mkdir -p /config/ssl
            cp /ssl/"$CERTFILE" /config/ssl/cert.pem
            cp /ssl/"$KEYFILE" /config/ssl/cert.key
            # Selkies runs as abc, not root as nginx did
            chown "$(bashio::config 'PUID')":"$(bashio::config 'PGID')" /config/ssl/cert.pem /config/ssl/cert.key
        fi
        echo "... done"
    else
        bashio::log.warning "...  certificate /ssl/$CERTFILE and /ssl/$KEYFILE not found, using the certificate already in /config/ssl (self-generated, or the last one copied there)"
    fi

fi
