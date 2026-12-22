#!/usr/bin/env bash
# shellcheck shell=bash
# Select the existing cluster, including the versioned layout used by older Immich images.
# Output only the selected directory; diagnostics go to stderr. Never move or delete data.
set -euo pipefail

base="${1:?Pass the configured PGDATA}"
shopt -s nullglob
candidates=()

# Include a pending swap even when the data directory was already renamed to its backup.
for path in "$base" "$base"/[0-9]*; do
    case "$path" in
        *.upgrade) path="${path%.upgrade}" ;;
    esac
    if [ "$path" != "$base" ] && [[ ! "${path##*/}" =~ ^[0-9]+$ ]]; then
        continue
    fi
    if [ -e "$path/PG_VERSION" ] || [ -s "$path.upgrade/READY" ]; then
        duplicate=false
        for candidate in "${candidates[@]}"; do
            [ "$candidate" != "$path" ] || duplicate=true
        done
        "$duplicate" || candidates+=("$path")
    fi
done

if [ "${#candidates[@]}" -gt 1 ]; then
    printf 'Multiple PostgreSQL clusters found; refusing to choose automatically: %s\n' "${candidates[*]}" >&2
    exit 1
fi

if [ "${#candidates[@]}" -eq 1 ]; then
    path="${candidates[0]}"
    if [ -s "$path.upgrade/READY" ] || [[ "$(cat "$path/PG_VERSION" 2>/dev/null)" =~ ^[0-9]+$ ]]; then
        printf '%s\n' "$path"
        exit 0
    fi
    echo "Invalid PG_VERSION in $path; refusing to initialize a database" >&2
    exit 1
fi

# Only a genuinely empty (or absent) data directory is a fresh install.
if [ -e "$base" ]; then
    [ -d "$base" ] || { echo "$base is not a directory" >&2; exit 1; }
    contents="$(find "$base" -mindepth 1 -maxdepth 1 -print -quit)" || exit 1
else
    contents=""
fi
backups=("$base".pg*.bak)
if [ -n "$contents" ] || [ "${#backups[@]}" -ne 0 ]; then
    echo "No PostgreSQL cluster found in non-empty $base; refusing to initialize a database" >&2
    exit 1
fi
printf '%s\n' "$base"
