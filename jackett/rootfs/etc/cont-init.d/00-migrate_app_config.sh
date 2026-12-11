#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

###########################################################
# Copy legacy data from /homeassistant/addons_config once #
###########################################################
# /homeassistant is read-only, so the legacy folders are never changed or deleted.
# Existing files in /config are never overwritten. If a file cannot be copied, the
# copy is retried at the next start.

MARKER="/config/.migrated_from_homeassistant"
# Each entry is "legacy folder:destination"
MIGRATIONS=(
    "/homeassistant/addons_config/Jackett:/config/Jackett"
    "/homeassistant/addons_config/cardigann:/config/cardigann"
)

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
        cp -a -n "$src"/. "$dst"/ || true
        while IFS= read -r file; do
            file="${file#./}"
            [ -e "$dst/$file" ] || [ -L "$dst/$file" ] || missing="$missing $src/$file"
        done < <(cd "$src" && find . ! -type d)
    done
    if [ -f "$LEGACY_SCRIPT" ]; then
        found=true
        cp -n "$LEGACY_SCRIPT" "/config/${slug}.sh" || true
        [ -f "/config/${slug}.sh" ] || missing="$missing $LEGACY_SCRIPT"
    fi
    if [ -n "$missing" ]; then
        bashio::log.error "These files could not be copied, the copy will be retried at the next start:$missing"
    else
        date > "$MARKER"
        if [ "$found" = true ]; then
            bashio::log.info "Copy complete. The old files in /homeassistant were left unchanged: delete them once the app works."
        fi
    fi
fi
