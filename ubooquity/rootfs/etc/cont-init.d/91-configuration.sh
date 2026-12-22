#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

###########
# FOLDERS #
###########
# Create the library folders that are missing. Existing ones keep their owner
jq -r '(.filesPaths + .comicsPaths + .booksPaths)[]?.pathString // empty' /config/preferences.json | while IFS= read -r folder; do
    [ -d "$folder" ] || { mkdir -p "$folder" && chown "$PUID:$PGID" "$folder"; } || true
done

chown -R "$PUID:$PGID" /config || true
