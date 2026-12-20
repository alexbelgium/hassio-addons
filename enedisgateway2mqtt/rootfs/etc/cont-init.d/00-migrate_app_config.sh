#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

###########################################################
# Copy legacy data from /homeassistant/addons_config once #
###########################################################
# /homeassistant is read-only, so the legacy folders are never changed or deleted.
# Existing files in /config are never overwritten. If a file is missing or differs
# after the copy, the app is stopped so it never starts on incomplete data, and the
# copy is retried at the next start.

MARKER="/config/.migrated_from_homeassistant"
# Each entry is "legacy folder or file:destination". The destination keeps the same
# path, so the app's options and the paths saved in its files stay valid.
MIGRATIONS=()
# Adds the folder of a path option (or the file itself when it sits directly in
# /config or /config/addons_config) if it was in the Home Assistant config folder
add_option_path() {
    local path="${1%/}"
    if [ "$2" = file ]; then
        case "$(dirname "$path")" in
            /config | /config/addons_config) ;;
            *) path="$(dirname "$path")" ;;
        esac
    fi
    case "$path" in
        /config | /config/addons_config) WHOLE_FOLDER="$WHOLE_FOLDER $path" ;;
        /config/?*) MIGRATIONS+=("/homeassistant/${path#/config/}:$path") ;;
    esac
}
WHOLE_FOLDER=""
location="$(bashio::config 'CONFIG_LOCATION')"
add_option_path "$location" file
# V1 keeps cache.db next to its config file: copy it too when the file sits directly in a top folder
case "$(dirname "$location")" in
    /config | /config/addons_config)
        for f in cache.db cache.db-journal cache.db-wal cache.db-shm; do
            add_option_path "$(dirname "$location")/$f" file
        done
        ;;
esac
# A V2 SQLite database set in /config through env_vars DATABASE_URL (the default is in /data)
db="$(jq -r '.env_vars[]? | select(.name == "DATABASE_URL") | .value' /data/options.json 2> /dev/null || true)"
case "$db" in
    sqlite*:////config/*)
        db="/${db#*:////}"
        db="${db%%\?*}"
        for f in "" -journal -wal -shm; do
            add_option_path "$db$f" file
        done
        ;;
esac

slug="${HOSTNAME/-/_}"
slug="${slug#*_}"
LEGACY_SCRIPT="/homeassistant/addons_autoscripts/${slug}.sh"

if [ ! -f "$MARKER" ]; then
    missing=""
    if [ -n "$WHOLE_FOLDER" ]; then
        bashio::log.error "An option points to the whole folder$WHOLE_FOLDER. Move this app's files from /homeassistant into a subfolder of this app's config folder and set the option to it."
        missing="$WHOLE_FOLDER"
    fi
    found=false
    for pair in "${MIGRATIONS[@]}"; do
        src="${pair%%:*}"
        dst="${pair#*:}"
        if [ -f "$src" ]; then
            found=true
            mkdir -p "$(dirname "$dst")" || true
            [ -e "$dst" ] || { cp -a "$src" "$dst.migrating" && mv "$dst.migrating" "$dst"; } || rm -f "${dst:?}.migrating"
            cmp -s "$src" "$dst" || missing="$missing $src"
            continue
        fi
        [ -d "$src" ] || continue
        found=true
        bashio::log.warning "Copying $src into this app's config folder ($dst)"
        mkdir -p "$dst" || true
        # Copy only what is missing. BusyBox "cp -n" skips everything when the destination exists.
        # Each file is copied under a short temporary name first, so a copy cut short (disk full) is retried.
        (
            cd "$src"
            find . -type d -exec mkdir -p "$dst"/{} \;
            find . ! -type d -print0 | while IFS= read -r -d '' f; do
                [ -e "$dst/$f" ] || [ -L "$dst/$f" ] || { t="$(dirname "$dst/$f")/.migrating.tmp" && cp -a "$f" "$t" && mv "$t" "$dst/$f"; } || rm -f "$(dirname "${dst:?}/${f:?}")/.migrating.tmp"
            done
        ) || true
        while IFS= read -r -d '' file; do
            file="${file#./}"
            if [ -L "$src/$file" ]; then
                [ "$(readlink "$src/$file")" = "$(readlink "$dst/$file")" ] || missing="$missing $src/$file"
            elif ! cmp -s "$src/$file" "$dst/$file"; then
                missing="$missing $src/$file"
            fi
        done < <(cd "$src" && find . ! -type d -print0)
    done
    # Files stored by slug: the custom script and the env_vars config.yaml (01-config_yaml.sh)
    for pair in "$LEGACY_SCRIPT:/config/${slug}.sh" "/homeassistant/addons_config/${slug}/config.yaml:/config/config.yaml"; do
        src="${pair%%:*}"
        dst="${pair#*:}"
        [ -f "$src" ] || continue
        found=true
        [ -e "$dst" ] || { cp "$src" "$dst.migrating" && mv "$dst.migrating" "$dst"; } || rm -f "${dst:?}.migrating"
        cmp -s "$src" "$dst" || missing="$missing $src"
    done
    if [ -n "$missing" ]; then
        bashio::log.error "These files are missing or differ in /config after the copy:$missing"
        bashio::log.error "The app is stopped to protect your data. The old files were not changed. Fix the cause (for example free disk space, or move away a different file with the same name in /config) and start the app again."
        bashio::app.stop || true
        # If the stop request does not take effect, wait here so the app never starts on incomplete data
        while true; do sleep 3600; done
    else
        date > "$MARKER"
        if [ "$found" = true ]; then
            bashio::log.info "Copy complete. The old files in /homeassistant were left unchanged."
        fi
    fi
fi
