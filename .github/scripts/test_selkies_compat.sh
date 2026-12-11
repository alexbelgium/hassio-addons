#!/usr/bin/env bash
# Exercise the shared startup scripts without a running Home Assistant or Docker.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
INGRESS="${1:-$REPO/browser_chromium/rootfs/etc/cont-init.d/90-ingress.sh}"
SSL="${2:-$REPO/browser_chromium/rootfs/etc/cont-init.d/90-ssl.sh}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

bashio::app.ingress_port() { printf '%s' "$TEST_PORT"; }
bashio::app.port() { if [[ "${DEVTOOLS:-false}" == true && "$1" == 9221 ]]; then printf '%s' 9221; fi; }
bashio::supervisor.ping() { return 0; }
bashio::config.true() { [[ "$1" == use_own_certs && "${OWN_CERTS:-false}" == true ]]; }
bashio::config() {
    case "$1" in
        PUID) command id -u ;;
        PGID) command id -g ;;
        certfile) printf '%s' fullchain.pem ;;
        keyfile) printf '%s' privkey.pem ;;
    esac
}
bashio::log.info() { printf '%s\n' "$*"; }
bashio::log.warning() { printf 'WARNING: %s\n' "$*"; }
bashio::log.error() { printf 'ERROR: %s\n' "$*" >&2; }
getent() { if [[ "$*" == 'passwd abc' ]]; then printf 'abc:x:0:0::%s/home:/bin/bash\n' "$ROOT"; else command getent "$@"; fi; }
id() { if [[ "$*" == '-u abc' ]]; then command id -u; elif [[ "$*" == '-g abc' ]]; then command id -g; else command id "$@"; fi; }
chown() { if [[ "$1" == abc:abc ]]; then shift; command chown "$(command id -u):$(command id -g)" "$@"; else command chown "$@"; fi; }
install() {
    local -a args=("$@")
    local i
    for ((i=1; i<${#args[@]}; i++)); do
        if [[ "${args[i]}" == abc ]]; then
            case "${args[i-1]}" in
                -o) args[i]="$(command id -u)" ;;
                -g) args[i]="$(command id -g)" ;;
            esac
        fi
    done
    command install "${args[@]}"
}
export -f bashio::app.ingress_port bashio::app.port bashio::supervisor.ping bashio::config.true bashio::config
export -f bashio::log.info bashio::log.warning bashio::log.error getent id chown install

new_fixture() {
    ROOT="$WORK/$1"
    export ROOT TEST_PORT=3000 DEVTOOLS=false OWN_CERTS=false
    mkdir -p "$ROOT"/{defaults,home,ssl,etc/nginx/sites-enabled,etc/nginx/sites-available,run/s6/container_environment}
    mkdir -p "$ROOT/etc/s6-overlay/s6-rc.d/"{svc-selkies,svc-nginx,init-nginx}
    RUN="$ROOT/etc/s6-overlay/s6-rc.d/svc-selkies/run"
    ENV_DIR="$ROOT/run/s6/container_environment"
    TEMPLATE="$ROOT/defaults/default.conf"
    SITE="$ROOT/etc/nginx/sites-enabled/ingress.conf"
    # Redirect the absolute container paths; all fixture writes stay under WORK.
    for script in "$INGRESS" "$SSL"; do
        sed -e "s|/defaults/|$ROOT/defaults/|g" -e "s|/etc/|$ROOT/etc/|g" \
            -e "s|/run/|$ROOT/run/|g" -e "s|/ssl/|$ROOT/ssl/|g" \
            "$script" > "$ROOT/$(basename "$script")"
    done
    unset CUSTOM_PORT CUSTOM_WS_PORT PIXELFLUX_WAYLAND SELKIES_WAYLAND SELKIES_WM XDG_CONFIG_HOME
}
run_ingress() { bash "$ROOT/$(basename "$INGRESS")"; }
run_ssl() { bash "$ROOT/$(basename "$SSL")"; }
assert_absent() { if grep -q "$1" "$2"; then printf 'Unexpected pattern %s in %s\n' "$1" "$2" >&2; return 1; fi; }

native_fixture() {
    cat > "$RUN" <<'RUNFILE'
#!/bin/bash
export CUSTOM_PORT=9999
exec s6-setuidgid abc \
  selkies session \
    --port="${CUSTOM_PORT:-3000}" \
    --https-port="${CUSTOM_HTTPS_PORT:-3001}" \
    --https-cert=FIXTURE_HOME/ssl/cert.pem \
    --https-key=FIXTURE_HOME/ssl/cert.key
RUNFILE
    sed -i "s|FIXTURE_HOME|$ROOT/home|g" "$RUN"
    printf '#!/bin/bash\n# selkies-session\nexec sleep infinity\n' > "$ROOT/defaults/startwm.sh"
    cp "$ROOT/defaults/startwm.sh" "$ROOT/defaults/startwm_wayland.sh"
    printf 'exec test-x11-app\n' > "$ROOT/defaults/autostart"
    printf 'exec test-wayland-app\n' > "$ROOT/defaults/autostart_wayland"
    touch "$ROOT/etc/.addon_image_home"
}
legacy_fixture() {
    cat > "$TEMPLATE" <<'NGINX'
server {
    #auth_basic "Login";
    #auth_basic_user_file /etc/nginx/.htpasswd;
    listen 3000 default_server;
    listen [::]:3000 default_server;
    location SUBFOLDERwebsockify {
        proxy_pass http://127.0.0.1:CWS;
        proxy_buffering off;
    }
}
server {
    listen 3001 ssl;
    ssl_certificate /config/custom/ssl/cert.pem;
    ssl_certificate_key /config/custom/ssl/cert.key;
    location SUBFOLDERwebsockify {
        proxy_pass http://127.0.0.1:CWS;
        proxy_buffering off;
    }
}
NGINX
}

bash -n "$INGRESS"
bash -n "$SSL"

new_fixture native-x11
native_fixture
run_ingress
[[ "$(cat "$ENV_DIR/CUSTOM_PORT")" == 3000 ]]
[[ "$(cat "$ENV_DIR/SUBFOLDER")" == / ]]
[[ "$(cat "$ENV_DIR/SELKIES_SUBFOLDER")" == / ]]
[[ "$(cat "$ENV_DIR/SELKIES_WM")" == true ]]
[[ "$(cat "$ROOT/home/.config/openbox/autostart")" == 'exec test-x11-app' ]]
printf 'custom user launch\n' > "$ROOT/home/.config/openbox/autostart"
run_ingress
[[ "$(cat "$ROOT/home/.config/openbox/autostart")" == 'custom user launch' ]]
[[ "$(grep -c '^# BEGIN ADDON SELKIES COMPAT$' "$RUN")" == 1 ]]
[[ "$(grep '^export CUSTOM_PORT=' "$RUN" | tail -n 1)" == 'export CUSTOM_PORT=3000' ]]
mkdir "$ROOT/bin"
cat > "$ROOT/bin/s6-setuidgid" <<'STUB'
#!/bin/bash
printf '%s:%s:%s\n' "$CUSTOM_PORT" "$SELKIES_WM" "$SELKIES_SUBFOLDER"
STUB
chmod +x "$ROOT/bin/s6-setuidgid"
[[ "$(PATH="$ROOT/bin:$PATH" bash "$RUN")" == 3000:true:/ ]]
grep -qx 'export SELKIES_WM=true' "$RUN"
bash -n "$RUN"
[[ ! -e "$SITE" ]]

new_fixture native-wayland
native_fixture
printf '%s' false > "$ENV_DIR/PIXELFLUX_WAYLAND"
printf '%s' 'true|locked' > "$ENV_DIR/SELKIES_WAYLAND"
run_ingress
[[ "$(cat "$ROOT/home/.config/labwc/autostart")" == 'exec test-wayland-app' ]]
[[ ! -e "$ROOT/home/.config/openbox/autostart" ]]

new_fixture native-custom-wm
native_fixture
printf '#!/bin/bash\nexec my-custom-wm\n' > "$ROOT/defaults/startwm.sh"
printf '%s' false > "$ENV_DIR/SELKIES_WM"
run_ingress
[[ "$(cat "$ENV_DIR/SELKIES_WM")" == false ]]
assert_absent '^export SELKIES_WM=' "$RUN"

new_fixture native-calibre
native_fixture
export TEST_PORT=8080
sed -i 's/CUSTOM_HTTPS_PORT:-3001/CUSTOM_HTTPS_PORT:-8181/' "$RUN"
run_ingress
[[ "$(cat "$ENV_DIR/CUSTOM_PORT")" == 8080 ]]
grep -Fq 'CUSTOM_HTTPS_PORT:-8181' "$RUN"

new_fixture native-normal-s6
native_fixture
rm "$ROOT/etc/.addon_image_home"
run_ingress
[[ "$(cat "$ENV_DIR/SELKIES_WM")" == true ]]
[[ ! -e "$ROOT/home/.config/openbox/autostart" ]]

new_fixture native-missing-metadata
native_fixture
export TEST_PORT=''
run_ingress
[[ ! -e "$ENV_DIR/CUSTOM_PORT" ]]

new_fixture native-invalid-port
native_fixture
export TEST_PORT=99999
if run_ingress; then printf 'Invalid ingress port accepted\n' >&2; exit 1; fi

new_fixture legacy-shared
legacy_fixture
touch "$ROOT/etc/.addon_image_home"
NGINX_INIT="$ROOT/etc/s6-overlay/s6-rc.d/init-nginx/run"
NGINX_RUN="$ROOT/etc/s6-overlay/s6-rc.d/svc-nginx/run"
printf '#!/bin/bash\ntrue\n' > "$NGINX_INIT"
printf '#!/bin/bash\nexec /usr/sbin/nginx -g "daemon off;"\n' > "$NGINX_RUN"
run_ingress
run_ingress
[[ ! -e "$SITE" ]]
[[ "$(grep -c '^map ' "$TEMPLATE")" == 1 ]]
[[ "$(grep -c '^server {' "$TEMPLATE")" == 2 ]]
grep -q 'listen 3000 default_server;' "$TEMPLATE"
grep -q 'listen 3001 ssl;' "$TEMPLATE"
grep -q '#auth_basic "Login";' "$TEMPLATE"
grep -q 'location /websockify' "$TEMPLATE"
grep -q 'location SUBFOLDERwebsockify' "$TEMPLATE"
grep -Fq 'vnc/index.html?path=api/hassio_ingress/$1/websockify?autoconnect' "$TEMPLATE"
[[ "$(grep -c '^# ADDON nginx template ready$' "$NGINX_INIT")" == 1 ]]
[[ "$(grep -c '^# BEGIN ADDON NGINX WAIT$' "$NGINX_RUN")" == 1 ]]
bash -n "$NGINX_INIT"
bash -n "$NGINX_RUN"

# If nginx and openssl are installed, check the actual expanded legacy template.
if command -v nginx >/dev/null && command -v openssl >/dev/null; then
    openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=fixture \
        -keyout "$ROOT/key.pem" -out "$ROOT/cert.pem" >/dev/null 2>&1
    sed -e 's|SUBFOLDER|/|g' -e 's|CWS|8082|g' \
        -e "s|/config/custom/ssl/cert.pem|$ROOT/cert.pem|g" \
        -e "s|/config/custom/ssl/cert.key|$ROOT/key.pem|g" \
        "$TEMPLATE" > "$ROOT/expanded.conf"
    printf 'pid %s/nginx.pid;\nerror_log stderr;\nevents {}\nhttp { access_log off; include %s/expanded.conf; }\n' \
        "$ROOT" "$ROOT" > "$ROOT/nginx.conf"
    nginx -t -p "$ROOT/" -c "$ROOT/nginx.conf"
fi

new_fixture legacy-brave
legacy_fixture
export TEST_PORT=8099 DEVTOOLS=true
printf '%s' 8765 > "$ENV_DIR/CUSTOM_WS_PORT"
printf '# DevTools fixture\n' > "$ROOT/etc/nginx/sites-available/devtools.conf"
cp "$TEMPLATE" "$ROOT/original.conf"
run_ingress
cmp "$TEMPLATE" "$ROOT/original.conf"
grep -q 'listen 8099 default_server;' "$SITE"
assert_absent 'listen \[::\]' "$SITE"
assert_absent 'listen 3001' "$SITE"
grep -q 'proxy_pass http://127.0.0.1:8765;' "$SITE"
[[ -f "$ROOT/etc/nginx/sites-enabled/devtools.conf" ]]
[[ ! -e "$ENV_DIR/SELKIES_WM" ]]

new_fixture legacy-calibre
legacy_fixture
export TEST_PORT=8080
printf '%s' 8080 > "$ENV_DIR/CUSTOM_PORT"
run_ingress
[[ ! -e "$SITE" ]]
[[ "$(cat "$ENV_DIR/CUSTOM_PORT")" == 8080 ]]

new_fixture native-ssl
native_fixture
export OWN_CERTS=true
printf 'certificate\n' > "$ROOT/ssl/fullchain.pem"
printf 'private key\n' > "$ROOT/ssl/privkey.pem"
run_ssl
cmp "$ROOT/ssl/fullchain.pem" "$ROOT/home/ssl/cert.pem"
cmp "$ROOT/ssl/privkey.pem" "$ROOT/home/ssl/cert.key"
[[ "$(stat -c '%a' "$ROOT/home/ssl/cert.key")" == 600 ]]

new_fixture legacy-ssl
legacy_fixture
export OWN_CERTS=true
printf 'certificate\n' > "$ROOT/ssl/fullchain.pem"
printf 'private key\n' > "$ROOT/ssl/privkey.pem"
run_ssl
grep -Fq "$ROOT/ssl/fullchain.pem;" "$TEMPLATE"
grep -Fq "$ROOT/ssl/privkey.pem;" "$TEMPLATE"

printf 'Selkies compatibility fixtures passed.\n'
