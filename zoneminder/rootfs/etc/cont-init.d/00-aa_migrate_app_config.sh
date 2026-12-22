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
SET_ASIDE="/config/.set_aside_before_migration"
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
add_option_path /config/addons_config/zoneminder dir
images="$(bashio::config 'Images_location')"
images="${images%/}"
case "$images" in
    /config/addons_config/zoneminder | /config/addons_config/zoneminder/*) ;;
    *) add_option_path "$images" dir ;;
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
    # Version 1.38.6.1 could not run this script and started on a new empty database. Set the
    # folders it made aside once, so the old data is not mixed with them. Nothing is deleted.
    if [ ! -e "$SET_ASIDE" ]; then
        for pair in "${MIGRATIONS[@]}"; do
            src="${pair%%:*}"
            dst="${pair#*:}"
            [ -z "$missing" ] || break
            [ -e "$src" ] && [ -e "$dst" ] || continue
            if [ ! -e "$dst.from_1.38.6.1" ] && mv -T "$dst" "$dst.from_1.38.6.1"; then
                bashio::log.warning "$dst was made by version 1.38.6.1, which did not copy your old data. It is kept as $dst.from_1.38.6.1"
            else
                missing=" $dst (could not be renamed to $dst.from_1.38.6.1)"
            fi
        done
        [ -n "$missing" ] || touch "$SET_ASIDE" || missing=" $SET_ASIDE (could not be created)"
    fi
    # These folders can be very large and /config is usually on the same disk as
    # /homeassistant: check there is room for the copy before starting it
    if [ -z "$missing" ]; then
        need=0
        for pair in "${MIGRATIONS[@]}"; do
            src="${pair%%:*}"
            dst="${pair#*:}"
            [ -e "$src" ] || continue
            if [ ! -e "$dst" ]; then
                need=$((need + $(du -sk "$src" | cut -f1)))
            else
                # Retry after a partial copy: count only the files still missing
                need=$((need + $(cd "$(dirname "$src")" && find "$(basename "$src")" -type f -print0 |
                    while IFS= read -r -d '' f; do [ -e "$(dirname "$dst")/$f" ] || stat -c %s "$f"; done |
                    awk '{s += $1} END {print int(s / 1024)}')))
            fi
        done
        free="$(df -Pk /config | awk 'NR==2 {print $4}')"
        # Keep a 10% margin so the disk is not left full
        if [ $((need + need / 10)) -gt "$free" ]; then
            bashio::log.error "Not enough free disk space to copy this app's files from /homeassistant: about $((need / 1024)) MB needed, $((free / 1024)) MB free. Nothing was copied."
            missing=" (not enough free space)"
        fi
    fi
    found=false
    for pair in "${MIGRATIONS[@]}"; do
        src="${pair%%:*}"
        dst="${pair#*:}"
        [ -z "$missing" ] || break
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
            find . \( -type f -o -type l \) -print0 | while IFS= read -r -d '' f; do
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
        done < <(cd "$src" && find . \( -type f -o -type l \) -print0)
    done
    # Files stored by slug: the custom script and the env_vars config.yaml (01-config_yaml.sh)
    for pair in "$LEGACY_SCRIPT:/config/${slug}.sh" "/homeassistant/addons_config/${slug}/config.yaml:/config/config.yaml"; do
        src="${pair%%:*}"
        dst="${pair#*:}"
        [ -z "$missing" ] || break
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
