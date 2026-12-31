#!/bin/bash
# Copy folders from one disk to another. Files deleted or replaced in the copy are moved to
# <destination>/_deleted/<date>/<folder>, not erased.
#
#   backup.sh <source> <destination> <days to keep deleted files, 0 = always> <folder>...
#   DRY_RUN=true lists the changes and writes nothing
#
# server.py reads the "===", "OK", "SKIP", "FAILED" and "Finished" lines: change both together

SRC="${1%/}" DST="${2%/}" KEEP_DAYS="$3"
shift 3
DRY_RUN="${DRY_RUN:-false}"

# A disk that is not mounted leaves an empty folder on the system disk: never fill that one
if [ ! -d "$DST" ] || [ "$(stat -c %d "$DST")" = "$(stat -c %d /)" ]; then
    echo "SKIP all: the destination $DST is not mounted"
    echo "Finished at $(date '+%F %T'), status 1"
    exit 1
fi

stamp=$(date +%F_%H%M%S)
status=0
options=(-a -H --delete --backup --partial --human-readable --stats)
# For the page: overall progress, sent at once
options+=(--info=progress2 --no-inc-recursive --outbuf=N)
if [ "$DRY_RUN" = true ]; then
    options+=(--dry-run --itemize-changes)
fi

for folder in "$@"; do
    echo "=== $folder ($(date '+%F %T')) ==="
    # An empty source usually means that the disk is not mounted
    if [ -z "$(ls -A "$SRC/$folder" 2> /dev/null)" ]; then
        echo "SKIP $folder: missing or empty in $SRC"
        status=1
        continue
    fi
    mkdir_failed=false
    if [ "$DRY_RUN" != true ]; then
        # rsync creates only the last folder of the path
        mkdir -p "$DST/$folder" || mkdir_failed=true
    fi
    rc=1
    if [ "$mkdir_failed" = false ]; then
        rc=0
        rsync "${options[@]}" --backup-dir="$DST/_deleted/$stamp/$folder" "$SRC/$folder/" "$DST/$folder/" || rc=$?
    fi
    case "$rc" in
        0) echo "OK $folder" ;;
        # Normal when an app writes in the folder during the copy
        24) echo "OK $folder: some files disappeared during the copy" ;;
        *)
            echo "FAILED $folder: rsync error $rc"
            status=1
            ;;
    esac
done

# Only folders named by this script, and by their name: rsync keeps the original file dates
if [ "$DRY_RUN" != true ] && [ "$KEEP_DAYS" -gt 0 ]; then
    limit=$(date -d "@$(($(date +%s) - KEEP_DAYS * 86400))" +%F)
    for old in "$DST"/_deleted/*; do
        name="${old##*/}"
        if [[ "$name" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{6}$ && "${name%_*}" < "$limit" ]]; then
            echo "Removing the deleted files of $name"
            rm -rf "$old"
        fi
    done
fi

echo "Finished at $(date '+%F %T'), status $status"
exit "$status"
