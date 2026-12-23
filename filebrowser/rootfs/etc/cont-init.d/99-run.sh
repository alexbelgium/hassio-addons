#!/usr/bin/env bashio
# shellcheck shell=bash
set -e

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

###################
# SSL CONFIG v1.0 #
###################

bashio::config.require.ssl
if bashio::config.true 'ssl'; then
    bashio::log.info "ssl enabled. If webui don't work, disable ssl or check your certificate paths"
    #set variables
    CERTFILE="-t /ssl/$(bashio::config 'certfile')"
    KEYFILE="-k /ssl/$(bashio::config 'keyfile')"
else
    CERTFILE=""
    KEYFILE=""
fi

#################
# NGINX SETTING #
#################

#declare port
#declare certfile
declare ingress_interface
declare ingress_port
#declare keyfile

FB_BASE_URL=$(bashio::app.ingress_entry)
export FB_BASE_URL

declare ADDON_PROTOCOL=http
# Generate Ingress configuration
if bashio::config.true 'ssl'; then
    ADDON_PROTOCOL=https
fi

# Expose the protocol to the docker HEALTHCHECK, which runs outside this
# shell and therefore cannot read the addon options
echo -n "${ADDON_PROTOCOL}" > /run/health_protocol

#port=$(bashio::app.port 80)
ingress_port=$(bashio::app.ingress_port)
ingress_interface=$(bashio::app.ip_address)
sed -i "s|%%protocol%%|${ADDON_PROTOCOL}|g" /etc/nginx/servers/ingress.conf
sed -i "s|%%port%%|${ingress_port}|g" /etc/nginx/servers/ingress.conf
sed -i "s|%%interface%%|${ingress_interface}|g" /etc/nginx/servers/ingress.conf
sed -i "s|%%subpath%%|${FB_BASE_URL}/|g" /etc/nginx/servers/ingress.conf
mkdir -p /var/log/nginx && touch /var/log/nginx/error.log

######################
# LAUNCH FILEBROWSER #
######################

NOAUTH=""

# Prevent conflicts
for folders in /etc/services.d /etc/s6-overlay; do
    [[ -d "$folders" ]] && rm -r "$folders"
done

# Disable authentification
if bashio::config.true 'NoAuth'; then
    if ! bashio::fs.file_exists "/data/noauth"; then
        rm /data/auth &> /dev/null || true
        rm /config/filebrowser.dB &> /dev/null || true
        touch /data/noauth
        bashio::log.warning "Auth method change, database reset"
    fi
    NOAUTH="--noauth"
    bashio::log.info "NoAuth option selected"
    if bashio::var.has_value "$(bashio::app.port 8080)"; then
        bashio::log.warning "SECURITY RISK: Filebrowser runs without authentication and port 8080 is published on host port $(bashio::app.port 8080)."
        bashio::log.warning "Anyone on your network can read, modify and delete every mapped folder, including your Home Assistant configuration and backups."
        bashio::log.warning "Disable the NoAuth option and change the admin password, or disable the port in the add-on Network settings and use Ingress."
    fi
else
    if ! bashio::fs.file_exists "/data/auth"; then
        rm /data/noauth &> /dev/null || true
        rm /config/filebrowser.dB &> /dev/null || true
        touch /data/auth
        bashio::log.warning "Auth method change, database reset"
    fi
    bashio::log.info "Username : admin. On a new database, the password is random and shown once, below in this log"
fi

# Set base folder
if bashio::config.has_value 'base_folder'; then
    BASE_FOLDER=$(bashio::config 'base_folder')
else
    BASE_FOLDER=/
fi

# Disable thumbnails
if bashio::config.true 'disable_thumbnails'; then
    DISABLE_THUMBNAILS="--disableThumbnails"
else
    DISABLE_THUMBNAILS=""
fi

# Disable thumbnails
if bashio::config.true 'follow_external_symlinks'; then
    FOLLOW_SYMLINKS="--followExternalSymlinks"
else
    FOLLOW_SYMLINKS=""
fi
# Remove configuration file
if [ -f /.filebrowser.json ]; then
    rm /.filebrowser.json
fi

bashio::log.info "Starting..."

# shellcheck disable=SC2086
/./bin/filebrowser --disablePreviewResize --disableTypeDetectionByHeader --cacheDir="/cache" $CERTFILE $KEYFILE --root="$BASE_FOLDER" --address=0.0.0.0 --port=8080 --database=/config/filebrowser.dB ${FOLLOW_SYMLINKS:+$FOLLOW_SYMLINKS} ${NOAUTH:+$NOAUTH} ${DISABLE_THUMBNAILS:+$DISABLE_THUMBNAILS} &
bashio::net.wait_for 8080 localhost 900 || true
bashio::log.info "Started !"
nginx || bashio::log.fatal "Nginx failed"
