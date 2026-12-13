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
# Each entry is "legacy folder:destination"
MIGRATIONS=()
# Each entry is "option:old path:new path"
REWRITES=()
# The config folder holds the CONFIG_LOCATION file (default /config/addons_config/seafile/config.yaml)
folder="$(dirname "$(bashio::config 'CONFIG_LOCATION')")"
case "$folder" in
    /config/?*)
        MIGRATIONS=("/homeassistant/${folder#/config/}:/config")
        # data_location (default /share/seafile) moves too if it was inside that folder
        REWRITES=("CONFIG_LOCATION:$folder:/config" "data_location:$folder:/config")
        ;;
esac

slug="${HOSTNAME/-/_}"
slug="${slug#*_}"
LEGACY_SCRIPT="/homeassistant/addons_autoscripts/${slug}.sh"

if [ ! -f "$MARKER" ]; then
    missing=""
    found=false
    for pair in "${MIGRATIONS[@]}"; do
        src="${pair%%:*}"
        dst="${pair#*:}"
        [ -d "$src" ] || continue
        found=true
        bashio::log.warning "Copying $src into this app's config folder ($dst)"
        mkdir -p "$dst"
        # Copy only what is missing. BusyBox "cp -n" skips everything when the destination exists.
        (
            cd "$src"
            find . -type d -exec mkdir -p "$dst"/{} \;
            find . ! -type d -print0 | while IFS= read -r -d '' f; do
                [ -e "$dst/$f" ] || [ -L "$dst/$f" ] || cp -a "$f" "$dst/$f"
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
        if grep -rlq "/config/addons_config" "$dst" 2> /dev/null; then
            bashio::log.warning "Some files in $dst still refer to /config/addons_config. Update those paths in the app settings:"
            grep -rl "/config/addons_config" "$dst" 2> /dev/null || true
        fi
    done
    # Files stored by slug: the custom script and the env_vars config.yaml (01-config_yaml.sh)
    for pair in "$LEGACY_SCRIPT:/config/${slug}.sh" "/homeassistant/addons_config/${slug}/config.yaml:/config/config.yaml"; do
        src="${pair%%:*}"
        dst="${pair#*:}"
        [ -f "$src" ] || continue
        found=true
        [ -e "$dst" ] || cp "$src" "$dst" || true
        cmp -s "$src" "$dst" || missing="$missing $src"
    done
    if [ -n "$missing" ]; then
        bashio::log.error "These files are missing or differ in /config after the copy:$missing"
        bashio::log.error "The app is stopped to protect your data. The old files were not changed. Fix the cause (for example free disk space, or move away a different file with the same name in /config) and start the app again."
        bashio::app.stop
    else
        # Options that still point to the old folder now point to the copy
        changed=false
        failed=false
        for rewrite in "${REWRITES[@]}"; do
            opt="${rewrite%%:*}"
            rest="${rewrite#*:}"
            old="${rest%%:*}"
            new="${rest#*:}"
            value="$(bashio::config "$opt")"
            case "$value" in
                "$old" | "$old"/*)
                    new="$new${value#"$old"}"
                    bashio::log.warning "Changing option $opt from $value to $new"
                    if bashio::app.option "$opt" "$new"; then
                        changed=true
                    else
                        failed=true
                    fi
                    ;;
            esac
        done
        if [ "$failed" = true ]; then
            bashio::log.error "An option could not be changed. The app is stopped and the copy is checked again at the next start."
            bashio::app.stop
        else
            date > "$MARKER"
            if [ "$found" = true ]; then
                bashio::log.info "Copy complete. The old files in /homeassistant were left unchanged."
            fi
            if [ "$changed" = true ]; then
                bashio::log.warning "Restarting the app so that it uses the new option values"
                bashio::app.restart
                # Do not start with the old values while the restart is pending
                while true; do sleep 3600; done
            fi
        fi
    fi
fi
