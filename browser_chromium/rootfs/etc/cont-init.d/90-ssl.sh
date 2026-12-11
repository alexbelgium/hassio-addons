#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Shared by Chromium/Brave and Webtop KDE/XFCE/Joplin Desktop.
# TODO(selkies-legacy): remove the nginx certificate branch with legacy ingress.
if ! bashio::config.true 'use_own_certs'; then exit 0; fi
CERTFILE="$(bashio::config 'certfile')"
KEYFILE="$(bashio::config 'keyfile')"
NGINX_CONFIG=/defaults/default.conf
if [ ! -f /ssl/"$CERTFILE" ] || [ ! -f /ssl/"$KEYFILE" ]; then
    bashio::log.warning "Referenced certificate or key not found in /ssl; keeping existing certificates"
    exit 0
fi

if [ -f "$NGINX_CONFIG" ]; then
    # data_location may have rewritten the original certificate path.
    CERT_REPLACEMENT="$(printf '%s' "/ssl/$CERTFILE" | sed 's/[\\&|]/\\&/g')"
    KEY_REPLACEMENT="$(printf '%s' "/ssl/$KEYFILE" | sed 's/[\\&|]/\\&/g')"
    sed -Ei "s|^([[:space:]]*ssl_certificate[[:space:]]+).*;|\1$CERT_REPLACEMENT;|" "$NGINX_CONFIG"
    sed -Ei "s|^([[:space:]]*ssl_certificate_key[[:space:]]+).*;|\1$KEY_REPLACEMENT;|" "$NGINX_CONFIG"
    if ! grep -Fq "/ssl/$CERTFILE;" "$NGINX_CONFIG" || ! grep -Fq "/ssl/$KEYFILE;" "$NGINX_CONFIG"; then
        bashio::log.warning "Could not set both nginx certificate paths; check the upstream template"
        exit 0
    fi
else
    # Selkies 2.3 reads the cert/key itself as abc. Read the actual service
    # paths after ha_lsio.sh and 20-folders.sh rewrote them for data_location.
    SELKIES_RUN=/etc/s6-overlay/s6-rc.d/svc-selkies/run
    if [ ! -f "$SELKIES_RUN" ]; then
        bashio::log.warning "Native Selkies service not found; keeping existing certificates"
        exit 0
    fi
    CERT_DEST="$(sed -nE 's|^[[:space:]]*--https-cert=([^[:space:]]+).*|\1|p' "$SELKIES_RUN")"
    KEY_DEST="$(sed -nE 's|^[[:space:]]*--https-key=([^[:space:]]+).*|\1|p' "$SELKIES_RUN")"
    if [[ "$CERT_DEST" != /* || "$KEY_DEST" != /* ]]; then
        bashio::log.warning "Native Selkies certificate paths not recognized; keeping existing certificates"
        exit 0
    fi
    # Custom PID1 add-ons already remapped abc in 20-folders; normal s6
    # images apply the configured PUID/PGID during init-adduser afterwards.
    if [ -f /etc/.addon_image_home ]; then
        CERT_UID="$(id -u abc)"
        CERT_GID="$(id -g abc)"
    else
        CERT_UID="$(bashio::config 'PUID')"
        CERT_GID="$(bashio::config 'PGID')"
    fi
    mkdir -p "$(dirname "$CERT_DEST")" "$(dirname "$KEY_DEST")"
    install -m 0644 -o "$CERT_UID" -g "$CERT_GID" /ssl/"$CERTFILE" "$CERT_DEST"
    install -m 0600 -o "$CERT_UID" -g "$CERT_GID" /ssl/"$KEYFILE" "$KEY_DEST"
fi
bashio::log.info "Configured referenced TLS certificate for the active desktop web server"
