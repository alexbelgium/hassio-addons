#!/usr/bin/env bashio

bashio::log.info "Starting Immich Power Tools"

# Ensure DB_HOST has no proto in front
extract_ip_or_domain() {
    local url="$1"
    if [[ "$url" =~ ^https?:// ]]; then
        bashio::log.warning "URL $url has a http:// or https:// prefix. This should not be, it is removed automatically"
        echo "$url" | sed -E 's|https?://([^/]+).*|\1|'
    else
        echo "$url"
    fi
}
DB_HOST="$(extract_ip_or_domain "$DB_HOST")"
export DB_HOST

# Function to ensure URL has http:// or https:// prefix
ensure_http_prefix() {
    local url="$1"
    if [[ -n "$url" && ! "$url" =~ ^https?:// ]]; then
        bashio::log.warning "URL $url does not have http:// or https:// prefix. Adding http:// by default. If cannot connect to immich, please adapt in your addon options"
        echo "http://$url"
    else
        echo "$url"
    fi
}

# Ensure IMMICH_URL and EXTERNAL_IMMICH_URL have http:// or https:// prefix
IMMICH_URL="$(ensure_http_prefix "$IMMICH_URL")"
export IMMICH_URL
EXTERNAL_IMMICH_URL="$(ensure_http_prefix "$EXTERNAL_IMMICH_URL")"
export EXTERNAL_IMMICH_URL

bashio::log.info "Starting NGinx..."
nginx &

# Listen on IPv6 too when the host has it
if [ -f /proc/net/if_inet6 ]; then
    export HOSTNAME="::"
fi

# -E: without it, sudo takes the options from /etc/environment and keeps the backslashes of escaped characters
# The app does not need the Supervisor's token
sudo -E -H -u nextjs env -u SUPERVISOR_TOKEN -u HASSIO_TOKEN node server.js
