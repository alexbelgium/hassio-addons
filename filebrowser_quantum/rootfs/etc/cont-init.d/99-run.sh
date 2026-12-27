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
    CERTFILE="/ssl/$(bashio::config 'certfile')"
    KEYFILE="/ssl/$(bashio::config 'keyfile')"
else
    CERTFILE=""
    KEYFILE=""
fi
export CERTFILE KEYFILE

#################
# NGINX SETTING #
#################

#declare port
#declare certfile
declare ingress_interface
declare ingress_port
#declare keyfile

# The app's own baseURL is the Supervisor ingress-entry path, unchanged from
# before: FileBrowser emits that prefix as absolute links in its HTML and JS,
# so it is also the path direct ip:port access has to use (see direct.conf).
FB_BASEURL=$(bashio::app.ingress_entry)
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

# --- Direct ip:port access (separate vhost, ingress untouched) ---
# Listens on 8072, published to the host as 8071 by config.yaml's `ports:`.
# Requests are passed through unchanged; the bare root and the two legacy
# /filebrowser_quantum paths are redirected to the app's baseURL, which is what
# its own links already point at.
sed -i "s|%%protocol%%|${ADDON_PROTOCOL}|g" /etc/nginx/servers/direct.conf
sed -i "s|%%subpath%%|${FB_BASEURL}/|g" /etc/nginx/servers/direct.conf

mkdir -p /var/log/nginx && touch /var/log/nginx/error.log

############################
# FILEBROWSER CONFIGURATION #
############################

mkdir -p /config /cache

# 1.x config (string server.database): both versions reject unknown keys, so
# move or drop the keys 2.0 removed and keep everything else (users and shares
# are in the database, imported below)
if [ -f "$FILEBROWSER_CONFIG" ] && [ "$(yq e '.server.database | tag' "$FILEBROWSER_CONFIG")" = "!!str" ]; then
    bashio::log.warning "Converting FileBrowser 1.x config to 2.0, backup saved to ${FILEBROWSER_CONFIG}.v1.bak"
    cp "$FILEBROWSER_CONFIG" "${FILEBROWSER_CONFIG}.v1.bak"
    yq e -i '
        .http *= (.server | pick(["socket", "tlsCert", "tlsKey", "externalUrl", "internalUrl", "disableWebDAV"])) |
        del(.server.database, .server.port, .server.listen, .server.baseURL, .server.socket, .server.tlsCert, .server.tlsKey, .server.externalUrl, .server.internalUrl, .server.disableWebDAV) |
        del(.http.trustedHeaders, .integrations.media.exiftoolPath, .userDefaults) |
        del(.server.sources[].config.conditionals, .server.sources[].config.indexingIntervalMinutes) |
        del(.server.sources[].config.rules[].fileNames, .server.sources[].config.rules[].folderNames)
    ' "$FILEBROWSER_CONFIG"
fi

# Copy default config if not existing
if [ ! -f "$FILEBROWSER_CONFIG" ]; then
    cp /home/filebrowser/data/config.yaml "$FILEBROWSER_CONFIG"
fi

bashio::log.info "Updating FileBrowser config..."

# --- Server (hardcoded values) ---
bashio::log.info "... set server"
yq e -i ".http.port = 8080"              "$FILEBROWSER_CONFIG"
# Only nginx uses this port: on 0.0.0.0 other add-ons could open it too
yq e -i ".http.listen = \"127.0.0.1\""  "$FILEBROWSER_CONFIG"
yq e -i ".http.trustProxyHeaders = true" "$FILEBROWSER_CONFIG"
yq e -i ".server.database.path = \"/config/database.sqlite\" | del(.server.database.migrateFrom)" "$FILEBROWSER_CONFIG"
# Import the 1.x BoltDB until the SQLite database exists
if [ -s /config/database.db ] && [ ! -s /config/database.sqlite ]; then
    yq e -i ".server.database.migrateFrom = \"/config/database.db\"" "$FILEBROWSER_CONFIG"
fi
yq e -i ".server.cacheDir = \"/cache\""  "$FILEBROWSER_CONFIG"

# --- Default user scope / source path ---
bashio::log.info "... set default user scope"
DEFAULT_USER_SCOPE=$(bashio::config 'default_user_scope' '/')

# Validate: must start with /
if [[ "$DEFAULT_USER_SCOPE" != /* ]]; then
    bashio::log.fatal "default_user_scope '${DEFAULT_USER_SCOPE}' is not a valid absolute path (must start with /). Stopping."
    exit 1
fi

# Validate: path must exist
if [ ! -d "$DEFAULT_USER_SCOPE" ]; then
    bashio::log.fatal "default_user_scope '${DEFAULT_USER_SCOPE}' does not exist or is not a directory. Stopping."
    exit 1
fi

bashio::log.info "... set source path and defaultUserScope to ${DEFAULT_USER_SCOPE}"
yq e -i ".server.sources[0].path = \"${DEFAULT_USER_SCOPE}\""  "$FILEBROWSER_CONFIG"
yq e -i ".server.sources[0].name = \"Default\""                "$FILEBROWSER_CONFIG"
yq e -i ".server.sources[0].config.defaultUserScope = \"${DEFAULT_USER_SCOPE}\"" "$FILEBROWSER_CONFIG"

# --- Base URL (from env or config) ---
bashio::log.info "... set base URL to allow ingress"
BASE_URL=$(bashio::config 'base_url' "${FB_BASEURL:-/}")
yq e -i ".http.baseURL = \"${BASE_URL}\"" "$FILEBROWSER_CONFIG"

# --- Auth method ---
AUTH_METHOD=$(bashio::config 'auth_method' 'password')
bashio::log.info "... authentication method set to $AUTH_METHOD"
if [[ "$AUTH_METHOD" == "noauth" ]] && bashio::var.has_value "$(bashio::app.port 8072)"; then
    bashio::log.warning "SECURITY RISK: FileBrowser Quantum runs without authentication and port 8072 is published on host port $(bashio::app.port 8072)."
    bashio::log.warning "Anyone on your network can read, modify and delete every mapped folder, including your Home Assistant configuration and backups."
    bashio::log.warning "Set auth_method to password, or disable the port in the add-on Network settings and use Ingress."
fi
# Other add-ons reach the direct vhost even when its port is not published
if [[ "$AUTH_METHOD" == "noauth" ]] && ! bashio::var.has_value "$(bashio::app.port 8072)"; then
    sed -i "s|listen 0.0.0.0:8072|listen 127.0.0.1:8072|" /etc/nginx/servers/direct.conf
fi
case "$AUTH_METHOD" in
    noauth)
        yq e -i ".auth.methods.noauth = true"            "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.password.enabled = false" "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.proxy.enabled = false"    "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.oidc.enabled = false"     "$FILEBROWSER_CONFIG"
        ;;
    password)
        yq e -i ".auth.methods.noauth = false"           "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.password.enabled = true"  "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.proxy.enabled = false"    "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.oidc.enabled = false"     "$FILEBROWSER_CONFIG"
        ;;
    proxy)
        yq e -i ".auth.methods.noauth = false"           "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.password.enabled = false" "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.proxy.enabled = true"     "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.oidc.enabled = false"     "$FILEBROWSER_CONFIG"
        ;;
    oidc)
        yq e -i ".auth.methods.noauth = false"           "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.password.enabled = false" "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.proxy.enabled = false"    "$FILEBROWSER_CONFIG"
        yq e -i ".auth.methods.oidc.enabled = true"      "$FILEBROWSER_CONFIG"
        ;;
    *)
        bashio::log.fatal "Unknown auth_method: $AUTH_METHOD"
        ;;
esac

######################
# LAUNCH FILEBROWSER #
######################

# Prevent conflicts
for folders in /etc/services.d /etc/s6-overlay; do
    [[ -d "$folders" ]] && rm -r "$folders"
done

bashio::log.info "Starting..."

cd /home/filebrowser
./filebrowser &
bashio::net.wait_for 8080 localhost 900 || true
bashio::log.info "Started !"
nginx || bashio::log.fatal "Nginx failed"
