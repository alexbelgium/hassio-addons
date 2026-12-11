#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Shared by Chromium, Brave, Webtop KDE/XFCE, Joplin Desktop and Calibre.
# TODO(selkies-legacy): remove the nginx branch once all supported upstream
# images (including the pinned XFCE/KasmVNC image) use native Selkies.
NGINX_TEMPLATE=/defaults/default.conf
SELKIES_RUN=/etc/s6-overlay/s6-rc.d/svc-selkies/run
ENVDIR=/run/s6/container_environment
INGRESS_PORT="$(bashio::app.ingress_port)"
if [[ -z "$INGRESS_PORT" || "$INGRESS_PORT" == null ]]; then
    bashio::log.warning "No ingress port reported; leaving the upstream web server unchanged"
    exit 0
fi
if ! [[ "$INGRESS_PORT" =~ ^[1-9][0-9]{0,4}$ ]] || [ "$INGRESS_PORT" -gt 65535 ]; then
    bashio::log.error "Invalid ingress port: $INGRESS_PORT"
    exit 1
fi

# Selkies >= 2.3 serves its own HTTP, HTTPS and WebSocket routes. HA strips
# the ingress prefix; the web client constructs relative asset/socket URLs.
if [ ! -f "$NGINX_TEMPLATE" ]; then
    if ! grep -qs '^exec s6-setuidgid abc ' "$SELKIES_RUN" || ! grep -qs 'selkies session' "$SELKIES_RUN"; then
        bashio::log.error "No legacy nginx template or supported native Selkies service found"
        exit 1
    fi
    mkdir -p "$ENVDIR"
    printf '%s' "$INGRESS_PORT" > "$ENVDIR/CUSTOM_PORT"
    printf '%s' / > "$ENVDIR/SUBFOLDER"
    printf '%s' / > "$ENVDIR/SELKIES_SUBFOLDER"
    # The custom PID1 entrypoint rewrites with-contenv shebangs and launches
    # oneshots in parallel. Export immediately before exec, after other
    # injected environment blocks, rather than relying only on the envdir.
    sed -i '/^# BEGIN ADDON SELKIES COMPAT$/,/^# END ADDON SELKIES COMPAT$/d' "$SELKIES_RUN"
    sed -i "/^exec s6-setuidgid abc /i # BEGIN ADDON SELKIES COMPAT\nexport CUSTOM_PORT=$INGRESS_PORT\nexport SUBFOLDER=/\nexport SELKIES_SUBFOLDER=/\n# END ADDON SELKIES COMPAT" "$SELKIES_RUN"

    # Claude Desktop #3349: the stock 2.3 startwm only sleeps. Enable the
    # built-in WM before the service starts, but never override a custom WM.
    WAYLAND_VALUE="${PIXELFLUX_WAYLAND:-false}"
    if [ -s "$ENVDIR/PIXELFLUX_WAYLAND" ]; then WAYLAND_VALUE="$(cat "$ENVDIR/PIXELFLUX_WAYLAND")"; fi
    WAYLAND_VALUE="${SELKIES_WAYLAND:-$WAYLAND_VALUE}"
    if [ -s "$ENVDIR/SELKIES_WAYLAND" ]; then WAYLAND_VALUE="$(cat "$ENVDIR/SELKIES_WAYLAND")"; fi
    WAYLAND_VALUE="${WAYLAND_VALUE%%|*}"
    if [[ "${WAYLAND_VALUE,,}" == true || "$WAYLAND_VALUE" == 1 ]]; then
        STARTWM=/defaults/startwm_wayland.sh
        AUTOSTART=/defaults/autostart_wayland
        WM_DIR=labwc
    else
        STARTWM=/defaults/startwm.sh
        AUTOSTART=/defaults/autostart
        WM_DIR=openbox
    fi
    if grep -qs '^# selkies-session$' "$STARTWM"; then
        printf '%s' true > "$ENVDIR/SELKIES_WM"
        sed -i '/^# END ADDON SELKIES COMPAT$/i export SELKIES_WM=true' "$SELKIES_RUN"
        # Webtop/Joplin use the custom PID1 and may race init-selkies-config's
        # first-run autostart copy. Seed it now, but keep existing user files.
        if [ -f /etc/.addon_image_home ] && [ -f "$AUTOSTART" ]; then
            DESKTOP_HOME="$(getent passwd abc | cut -d: -f6)"
            CONFIG_HOME="${XDG_CONFIG_HOME:-$DESKTOP_HOME/.config}"
            if [ -s "$ENVDIR/XDG_CONFIG_HOME" ]; then CONFIG_HOME="$(cat "$ENVDIR/XDG_CONFIG_HOME")"; fi
            TARGET="$CONFIG_HOME/$WM_DIR/autostart"
            if [ ! -e "$TARGET" ] && [ ! -L "$TARGET" ]; then
                for dir in "$CONFIG_HOME" "$CONFIG_HOME/$WM_DIR"; do
                    if [ ! -d "$dir" ]; then
                        mkdir -p "$dir"
                        chown abc:abc "$dir"
                    fi
                done
                install -m 0644 -o abc -g abc "$AUTOSTART" "$TARGET"
            fi
        fi
        bashio::log.info "Enabled native Selkies WM ($WM_DIR) before session startup"
    fi
    bashio::log.info "Native Selkies ingress on HTTP port $INGRESS_PORT"
    if [ -f /etc/nginx/sites-available/devtools.conf ] && bashio::supervisor.ping 2>/dev/null && [[ -n "$(bashio::app.port 9221)" ]]; then
        bashio::log.warning "The legacy DevTools proxy on port 9221 is unavailable with native Selkies"
    fi
    exit 0
fi

# Legacy Selkies/KasmVNC: retain the upstream nginx stack and WebSocket port.
NGINX_INIT=/etc/s6-overlay/s6-rc.d/init-nginx/run
NGINX_SITES=/etc/nginx/sites-enabled
if grep -qs '/etc/nginx/http.d/' "$NGINX_INIT"; then NGINX_SITES=/etc/nginx/http.d; fi
LEGACY_PORT="${CUSTOM_PORT:-3000}"
if [ -s "$ENVDIR/CUSTOM_PORT" ]; then LEGACY_PORT="$(cat "$ENVDIR/CUSTOM_PORT")"; fi

# KasmVNC needs the ingress token in its relative VNC WebSocket URL. Match
# only the HA ingress path header; direct HTTP/HTTPS keeps the original URL.
# Keep this rewrite only on the legacy branch and never trust it for auth.
add_ingress_rewrite() {
    local config="$1" tmp
    if grep -Fq '$addon_ingress_vnc_url' "$config"; then return; fi
    tmp="$(mktemp)"
    {
        cat <<'NGINX'
map $http_x_ingress_path $addon_ingress_vnc_url {
    default "vnc/index.html?autoconnect";
    ~^/api/hassio_ingress/([A-Za-z0-9_-]+)/?$ "vnc/index.html?path=api/hassio_ingress/$1/websockify?autoconnect";
}
NGINX
        cat "$config"
    } > "$tmp"
    sed -i '/^[[:space:]]*proxy_buffering[[:space:]]/a\    proxy_set_header Accept-Encoding "";\n    sub_filter_once off;\n    sub_filter_types *;\n    sub_filter "vnc/index.html?autoconnect" $addon_ingress_vnc_url;' "$tmp"
    cat "$tmp" > "$config"
    rm -f "$tmp"
}

mkdir -p "$NGINX_SITES"
if [[ "$INGRESS_PORT" == "$LEGACY_PORT" ]]; then
    # One HTTP listener for ingress and direct access: a second default_server
    # on this port would make nginx fail to start. Keep upstream password/TLS
    # setup; consequently the configured password also protects ingress.
    # HA strips the prefix, so use root for the HTTP block only.
    tmp="$(mktemp)"
    awk '/^[[:space:]]*server[[:space:]]*\{/ {n++} n==1 {gsub(/SUBFOLDER/, "/")} {print}' "$NGINX_TEMPLATE" > "$tmp"
    cat "$tmp" > "$NGINX_TEMPLATE"
    rm -f "$tmp"
    add_ingress_rewrite "$NGINX_TEMPLATE"
    rm -f "$NGINX_SITES/ingress.conf"

    # With the custom PID1, nginx can otherwise start before init-nginx has
    # copied and expanded the shared HTTP template. Normal s6 already orders it.
    NGINX_RUN=/etc/s6-overlay/s6-rc.d/svc-nginx/run
    if [ -f /etc/.addon_image_home ] && [ -f "$NGINX_INIT" ] && grep -qs '^exec .*nginx ' "$NGINX_RUN"; then
        rm -f /run/addon-nginx-ready
        if ! grep -Fq '# ADDON nginx template ready' "$NGINX_INIT"; then
            printf '\n# ADDON nginx template ready\ntouch /run/addon-nginx-ready\n' >> "$NGINX_INIT"
        fi
        sed -i '/^# BEGIN ADDON NGINX WAIT$/,/^# END ADDON NGINX WAIT$/d' "$NGINX_RUN"
        sed -i '/^exec .*nginx /i # BEGIN ADDON NGINX WAIT\nfor _addon_wait in {1..60}; do\n    [ -f /run/addon-nginx-ready ] \&\& break\n    sleep 1\ndone\n[ -f /run/addon-nginx-ready ] || { echo "nginx init did not finish" >\&2; exit 1; }\n# END ADDON NGINX WAIT' "$NGINX_RUN"
    fi
    bashio::log.info "Legacy nginx ingress using shared HTTP listener on $INGRESS_PORT"
else
    # Brave (and custom legacy HTTP port overrides) retains a separate ingress
    # server, leaving the upstream direct HTTP/HTTPS listeners unchanged.
    NGINX_CONFIG="$NGINX_SITES/ingress.conf"
    awk '/^[[:space:]]*server[[:space:]]*\{/ {n++; if(n==2) exit} n==1 {print}' "$NGINX_TEMPLATE" > "$NGINX_CONFIG"
    sed -i '/listen \[::\]/d' "$NGINX_CONFIG"
    sed -i -E "s|^([[:space:]]*listen[[:space:]]+)3000([[:space:];])|\1$INGRESS_PORT\2|" "$NGINX_CONFIG"
    CWS="${CUSTOM_WS_PORT:-8082}"
    if [ -s "$ENVDIR/CUSTOM_WS_PORT" ]; then CWS="$(cat "$ENVDIR/CUSTOM_WS_PORT")"; fi
    if ! [[ "$CWS" =~ ^[1-9][0-9]{0,4}$ ]] || [ "$CWS" -gt 65535 ]; then CWS=8082; fi
    sed -i "s|SUBFOLDER|/|g; s|CWS|$CWS|g; s|REPLACE_HOME|${HOME:-/root}|g; s|REPLACE_DOWNLOADS_PATH|${HOME:-/config}|g" "$NGINX_CONFIG"
    add_ingress_rewrite "$NGINX_CONFIG"
    bashio::log.info "Legacy nginx ingress using separate HTTP listener on $INGRESS_PORT"
fi

# Browser DevTools proxy only on legacy nginx and only when explicitly mapped.
if [ -f /etc/nginx/sites-available/devtools.conf ] && bashio::supervisor.ping 2>/dev/null && [[ -n "$(bashio::app.port 9221)" ]]; then
    cp /etc/nginx/sites-available/devtools.conf "$NGINX_SITES/"
fi
