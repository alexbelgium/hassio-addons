#!/usr/bin/env bashio
# shellcheck shell=bash
set -e

############################
# EXPOSE APP.INI IN CONFIG #
############################

# Ensure the gitea conf directory exists
mkdir -p /data/gitea/conf

# If a real file (not a symlink) exists, move it to /config.
# This covers both the initial migration from older installs and the post-wizard
# case where Gitea's atomic SaveTo replaces the symlink with the completed config.
# Always overwrite /config/app.ini so the installed settings are never discarded.
if [ -f "/data/gitea/conf/app.ini" ] && [ ! -L "/data/gitea/conf/app.ini" ]; then
    bashio::log.info "Moving app.ini to app_config folder for direct access"
    cp /data/gitea/conf/app.ini /config/app.ini
    rm /data/gitea/conf/app.ini
fi

# Symlink /data/gitea/conf/app.ini -> /config/app.ini so the file is visible in the
# app_config folder (accessible via the HA file editor). When Gitea's first-run
# wizard writes the config it lands in /config/app.ini via this symlink.
if [ ! -L "/data/gitea/conf/app.ini" ]; then
    ln -s /config/app.ini /data/gitea/conf/app.ini
    bashio::log.info "app.ini is now accessible in your app_config folder"
fi

##################
# APPLY SETTINGS #
##################

# Gitea writes the GITEA__section__KEY variables to app.ini when it starts, and leaves
# every other setting alone

bashio::config.require.ssl
if bashio::config.true 'ssl'; then
    PROTOCOL=https
    bashio::log.info "ssl is enabled"
    GITEA__server__CERT_FILE="/ssl/$(bashio::config 'certfile')"
    GITEA__server__KEY_FILE="/ssl/$(bashio::config 'keyfile')"
    export GITEA__server__CERT_FILE GITEA__server__KEY_FILE
    chmod 744 /ssl/*
else
    PROTOCOL=http
fi
export GITEA__server__PROTOCOL="$PROTOCOL"
echo -n "${PROTOCOL}" > /run/health_protocol

if bashio::config.has_value 'APP_NAME'; then
    GITEA____APP_NAME="$(bashio::config 'APP_NAME')"
    export GITEA____APP_NAME
fi

if bashio::config.has_value 'DOMAIN'; then
    GITEA__server__DOMAIN="$(bashio::config 'DOMAIN')"
    export GITEA__server__DOMAIN
fi

if bashio::config.has_value 'ROOT_URL'; then
    GITEA__server__ROOT_URL="$(bashio::config 'ROOT_URL')"
    export GITEA__server__ROOT_URL
    bashio::log.blue "ROOT_URL set, using value : $GITEA__server__ROOT_URL"
fi

##############
# LAUNCH APP #
##############

bashio::log.info "Please wait while the app is loading !"

/./usr/bin/entrypoint
