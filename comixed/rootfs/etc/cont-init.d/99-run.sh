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

INGRESS="false"
if [[ "$INGRESS" == "true" ]]; then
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

    # Correct baseurl
    for file in /config/hypercorn.toml $(find /usr -name hypercorn.toml.default); do
        if [ -f "$file" ]; then
            sed -i "/root_path/d" "$file"
            sed -i "1a root_path = \"${FB_BASEURL}\"" "$file"
        fi
    done
fi

###########
# FOLDERS #
###########

echo "Create structure"
mkdir -p /config/comic_data
mkdir -p /config/library
mkdir -p /config/imports
mkdir -p /config/database
ln -sf /config/comic_data /comic_data
ln -sf /config/library /library
ln -sf /config/imports /imports
ln -sf /config/database /root/.comixed

################
# OLD DATABASE #
################

# ComiXed 4 stops at start on a database written by ComiXed 1.6 (add-on 1.4 and older)
database=/config/database/comixed.mv.db
if [ -f "$database" ] && head -c 4096 "$database" | grep -aq 'format:1,'; then
    old="$database.1.6"
    if [ -e "$old" ]; then old="$old.$(date +%Y%m%d%H%M%S)"; fi
    mv "$database" "$old" || bashio::exit.nok "Could not rename the old database $database"
    bashio::log.warning "ComiXed 4 cannot open the database of ComiXed 1.6: starting with an empty library, please import your comics again"
    bashio::log.warning "The old database is kept as $old in the add-on config folder"
fi

##############
# LAUNCH APP #
##############

bashio::log.info "On a new installation, the web interface asks you to create the admin account"

bashio::log.info "Starting..."

/app/comixed-release/bin/run.sh -L /config/comixed.log

#& true
#bashio::net.wait_for 7171 localhost 900 || true
#bashio::log.info "Started !"
#exec nginx
