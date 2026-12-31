#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

##########
# INIT   #
##########

# Define preferences line
CONFIG_LOCATION=/config/qBittorrent
mkdir -p "$CONFIG_LOCATION"

# copy default config
if [ ! -f "$CONFIG_LOCATION"/qBittorrent.conf ]; then
    cp /defaults/qBittorrent.conf "$CONFIG_LOCATION"/qBittorrent.conf
fi

cd "$CONFIG_LOCATION"/ || true
LINE=$(sed -n '/\[Preferences\]/=' qBittorrent.conf) || bashio::exit.nok "qBittorrent.conf not valid"
LINE=$((LINE + 1))

# qBittorrent >= 5.3 reads WebUI settings from [WebUI] instead of [Preferences]
grep -q '^\[WebUI\]' qBittorrent.conf || printf '\n[WebUI]\n' >> qBittorrent.conf

# Remove unused folders
if [ -d "$CONFIG_LOCATION"/addons_config ]; then rm -r "$CONFIG_LOCATION"/addons_config; fi
if [ -d "$CONFIG_LOCATION"/qBittorrent ]; then rm -r "$CONFIG_LOCATION"/qBittorrent; fi

# Check file size
ORIGINAL_SIZE="$(wc -c "$CONFIG_LOCATION"/qBittorrent.conf)"

###########
# TIMEOUT #
###########

if bashio::config.has_value 'run_duration'; then
    echo "Timer mode set"
else
    rm -r /etc/services.d/timer
fi

##################
# Default folder #
##################

# Set configuration
if bashio::config.has_value 'SavePath'; then

    # Set variable
    DOWNLOADS=$(bashio::config 'SavePath')
    DOWNLOADS=${DOWNLOADS:-/share/downloads} # Default if not set

    # Replace save path
    sed -i -e "/SavePath/d" \
        -e "/\[Preferences\]/a Downloads\\\SavePath=$DOWNLOADS" \
        -e "/\[AutoRun\]/a Downloads\\\DefaultSavePath=$DOWNLOADS" \
        -e "/\[Preferences\]/a Downloads\\\DefaultSavePath=$DOWNLOADS" \
        -e "/\[BitTorrent\]/a Downloads\\\DefaultSavePath=$DOWNLOADS" \
        -e "/\[BitTorrent\]/a Session\\\DefaultSavePath=$DOWNLOADS" qBittorrent.conf

    # Info
    bashio::log.info "Downloads can be found in $DOWNLOADS"
fi

# Check before mkdir or chown can touch a local fallback directory.
storage_ready() {
    local folder
    for folder in "$@"; do
        timeout -k 3 15 s6-setuidgid abc bash -seC -- "$folder" "$probe" <<'CHECK' || return 1
[[ "$1" == /* ]] && cd -- "$1" || exit 1
case "$(stat -f -c %t .)" in
    ff534d42|fe534d42|6969) ;; # CIFS, SMB2, NFS
    *) echo "Expected an SMB or NFS mount at $1" >&2; exit 1 ;;
esac
# Remove any probe left by a failed attempt before creating another.
rm -f -- "$2"
: > "$2"
rm -- "$2"
CHECK
    done
}

folders=$(bashio::config 'wait_for_storage')
# Standalone returns a JSON array. HAOS returns one path per line.
if [[ "$folders" == \[* ]]; then
    folders=$(jq -r '.[]' <<< "$folders")
fi
if [[ -n "$folders" && "$folders" != null ]]; then
    mapfile -t paths <<< "$folders"
    probe=".qbit-ready.$(< /proc/sys/kernel/random/uuid)"
    until storage_ready "${paths[@]}"; do
        bashio::log.warning "Network storage unavailable, retrying in 10 seconds"
        sleep 10
    done
fi

# Create default location
if [ ! -d "$DOWNLOADS" ]; then
    mkdir -p "$DOWNLOADS" || bashio::log.fatal "Error : folder defined in SavePath doesn't exist and can't be created. Check path"
fi
chown -R "$PUID:$PGID" "$DOWNLOADS" || bashio::log.fatal "Error, please check default save folder configuration in addon"

sed -i -e "/^\(WebUI\\\\\)\?Address=/d" \
    -e "/^\[WebUI\]/a Address=\*" qBittorrent.conf

# Keep the existing Ingress defaults unless the user manages these in qBittorrent.
if ! bashio::config.true 'preserve_webui_security'; then
    sed -i -e "/CSRFProtection/d" \
        -e "/ClickjackingProtection/d" \
        -e "/HostHeaderValidation/d" \
        -e "/^\[WebUI\]/a CSRFProtection=false" \
        -e "/^\[WebUI\]/a ClickjackingProtection=false" \
        -e "/^\[WebUI\]/a HostHeaderValidation=false" qBittorrent.conf
fi

#sed -i '/WebUI\ReverseProxySupportEnabled/d' qBittorrent.conf
#sed -i "$LINE i\WebUI\\\ReverseProxySupportEnabled=true" qBittorrent.conf

################
# Correct Port #
################

# sed -i '/PortRangeMin/d' qBittorrent.conf
# sed -i "$LINE i\Connection\\\PortRangeMin=6881" qBittorrent.conf
sed -i "s|6881|59595|g" qBittorrent.conf # Correction if required

#########################
# Interface binding mode #
#########################

if ! bashio::config.true 'openvpn_enabled' && ! bashio::config.true 'wireguard_enabled'; then
    sed -i '/Interface/d' qBittorrent.conf
    bashio::log.info "No VPN selected: qBittorrent interface binding removed (all interfaces allowed)"
fi

################
# SSL CONFIG   #
################

# Clean data
sed -i '/HTTPS/d' qBittorrent.conf

bashio::config.require.ssl
if bashio::config.true 'ssl'; then
    bashio::log.info "ssl enabled. If webui don't work, disable ssl or check your certificate paths"
    #set variables
    CERTFILE=$(bashio::config 'certfile')
    KEYFILE=$(bashio::config 'keyfile')

    #Modify configuration
    sed -i "/^\[WebUI\]/a HTTPS\\\Enabled=True" qBittorrent.conf
    sed -i "/^\[WebUI\]/a HTTPS\\\CertificatePath=/ssl/$CERTFILE" qBittorrent.conf
    sed -i "/^\[WebUI\]/a HTTPS\\\KeyPath=/ssl/$KEYFILE" qBittorrent.conf
fi

################
# WHITELIST    #
################

cd "$CONFIG_LOCATION"/ || true

WHITELIST="$(bashio::config 'whitelist')"
# Sanitize blanks after comma
WHITELIST="${WHITELIST// /}"
WHITELIST="${WHITELIST//,/,\ }"
#clean data
sed -i '/AuthSubnetWhitelist/d' qBittorrent.conf

if [[ "${#WHITELIST}" -gt 5 ]]; then
    sed -i "/^\[WebUI\]/a AuthSubnetWhitelistEnabled=true" qBittorrent.conf
    sed -i "/^\[WebUI\]/a AuthSubnetWhitelist=$WHITELIST" qBittorrent.conf
    bashio::log.info "Whitelisted subsets will not require a password : $WHITELIST"
else
    sed -i "/^\[WebUI\]/a AuthSubnetWhitelistEnabled=false" qBittorrent.conf
    bashio::log.info "Whitelisted subsets deactivated"
fi

###############
# USERNAME    #
###############

cd "$CONFIG_LOCATION"/ || true
if bashio::config.has_value 'Username'; then
    USERNAME="$(bashio::config 'Username')"
else
    USERNAME="admin"
fi

#clean data
sed -i '/^\(WebUI\\\)\?Username=/d' qBittorrent.conf
#add data
sed -i "/^\[WebUI\]/a Username=$USERNAME" qBittorrent.conf
bashio::log.info "WEBUI username set to $USERNAME"

# Add default password if not existing
if ! grep -q Password_PBKDF2 qBittorrent.conf; then
    sed -i "/^\[WebUI\]/a Password_PBKDF2=\"@ByteArray(cps93Gf8ma8EM3QRon+spg==:wYFoMNVmdiqzWYQ6mFrvET+RRbBSIPVfXFFeEy0ZEagxvNuEF7uGVnG5iq8oeu38kGLtmJqCM2w8cTdtORDP2A==)\"" qBittorrent.conf
fi

####################
# REBOOT IF NEEDED #
####################

# Reboot if first time password is set, or if password is changed

# Check file size
if [[ "$ORIGINAL_SIZE" != "$(wc -c "$CONFIG_LOCATION"/qBittorrent.conf)" ]]; then
    bashio::log.warning "Configuration changed, rebooting"
    sleep 5
    bashio::app.restart
fi

################
# Alternate UI #
################

CUSTOMUI=$(bashio::config 'customUI')

# Clean data if not custom
if [ ! "$CUSTOMUI" = custom ]; then
    sed -i '/AlternativeUIEnabled/d' qBittorrent.conf
    sed -i '/RootFolder/d' qBittorrent.conf
    rm -f -r /webui
    mkdir -p /webui
    chown "$PUID:$PGID" /webui
fi

# Clean data if not custom
if [ "$CUSTOMUI" = default ]; then
    echo ""
    bashio::log.warning "Default Webui selected ! It will not work for ingress, which will stay with vuetorrent"
    echo ""
    sed -i '/AlternativeUIEnabled/d' qBittorrent.conf
    sed -i '/RootFolder/d' qBittorrent.conf
    # Update ingress webui
    curl -f -s -S -O -J -L https://github.com/VueTorrent/VueTorrent/releases/latest/download/vuetorrent.zip > /dev/null
    unzip -o vuetorrent.zip -d / > /dev/null
    rm vuetorrent.zip
fi

# Install webui
if bashio::config.has_value 'customUI' && [ ! "$CUSTOMUI" = default ] && [ ! "$CUSTOMUI" = custom ]; then
    ### Variables
    bashio::log.info "Alternate UI enabled : $CUSTOMUI. If webui don't work, disable this option"

    ### Download WebUI
    case $CUSTOMUI in
        "vuetorrent")
            curl -f -s -S -J -L -o /webui/release.zip https://github.com/VueTorrent/VueTorrent/releases/latest/download/vuetorrent.zip > /dev/null
            ;;

        "qbit-matUI")
            curl -f -s -S -J -L -o /webui/release.zip "$(curl -f -s -L https://api.github.com/repos/bill-ahmed/qbit-matUI/releases/latest | grep -o "http.*Unix.*.zip" | head -1)" > /dev/null
            echo ""
            bashio::log.warning "qbit-matUI selected ! It will not work for ingress, which will stay with vuetorrent"
            echo ""
            ;;

        "qb-web")
            curl -f -s -S -J -L -o /webui/release.zip "$(curl -f -s -L https://api.github.com/repos/CzBiX/qb-web/releases | grep -o "http.*qb-web-.*zip" | head -1)" > /dev/null
            ;;

    esac || { bashio::log.warning "$CUSTOMUI could not be downloaded, please raise an issue on the github repository. The default UI will be used" && exit 0; }

    ### Install WebUI
    mkdir -p /webui/"$CUSTOMUI"
    unzip -q /webui/release.zip -d /webui/"$CUSTOMUI"
    rm /webui/*.zip
    CUSTOMUIDIR="$(dirname "$(find /webui/"$CUSTOMUI" -iname "public" -type d)")"
    sed -i "/^\[WebUI\]/a AlternativeUIEnabled=true" "$CONFIG_LOCATION"/qBittorrent.conf
    sed -i "/^\[WebUI\]/a RootFolder=$CUSTOMUIDIR" "$CONFIG_LOCATION"/qBittorrent.conf
    # Set ingress ui
    if [[ "$CUSTOMUI" != qbit-matUI ]]; then
        sed -i "s=/vuetorrent/public/=$CUSTOMUIDIR/public/=g" /etc/nginx/servers/ingress.conf || true
        sed -i "s=vue.torrent=$CUSTOMUI.torrent=g" /etc/nginx/servers/ingress.conf || true
    fi
fi

##########
# CLOSE  #
##########

if grep -q "yify.foo" "$CONFIG_LOCATION"/qBittorrent.conf; then
    bashio::log.warning "yify.foo found in qBittorrent.conf, this is a safety issue. It is removed now, but you should check your configuration."
    sed -i '/yify.foo/d' "$CONFIG_LOCATION"/qBittorrent.conf
fi

bashio::log.info "Default username/password : $USERNAME/homeassistant"
bashio::log.info "Configuration can be found in $CONFIG_LOCATION"
