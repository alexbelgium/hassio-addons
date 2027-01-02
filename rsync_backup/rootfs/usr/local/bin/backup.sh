#!/bin/bash
# Copy folders from one disk to another. Files deleted or replaced in the copy are moved to
# <destination>/_deleted/<date>/<folder>, not erased, unless the options say otherwise.
#
#   backup.sh <source> <destination> <days to keep deleted files, 0 = always> <folder>...
#   DRY_RUN=true lists the changes and writes nothing
#   OPTIONS are the options of rsync that the user can change, separated by spaces
#   EXCLUDE lists the files and folders to leave out, one path per line: Photos/cache. Their
#   existing copies stay
#
# server.py reads the "===", "OK", "SKIP", "FAILED", "ERROR" and "Finished" lines: change both together

SRC="${1%/}" DST="${2%/}" KEEP_DAYS="$3"
shift 3
DRY_RUN="${DRY_RUN:-false}"
mapfile -t excluded <<< "${EXCLUDE:-}"

finish() {
    echo "Finished at $(date '+%F %T'), status $1"
    exit "$1"
}

# A disk that is not mounted leaves a folder on the system disk: never fill that one.
# /share and /media are on the same disk as /config
mounted() {
    local device
    device=$(stat -L -c %d "$DST" 2> /dev/null) && [ "$device" != "$(stat -c %d /)" ] && [ "$device" != "$(stat -c %d /config)" ]
}

# rsync would follow a link in the destination and delete files elsewhere, even in the source
is_real() {
    local path="$DST/$1"
    while [ "$path" != "$DST" ]; do
        [ ! -L "$path" ] || return 1
        path="${path%/*}"
    done
}

exec 9> /tmp/backup.lock
if ! flock -n 9; then
    echo "ERROR a backup is already running"
    finish 1
fi

stamp=$(date +%F_%H%M%S)
status=0
read -ra options <<< "${OPTIONS---links --perms --times --owner --group --devices --specials --hard-links --delete --backup}"
options+=(--recursive --partial-dir=.rsync-partial --human-readable --stats)
# For the page: overall progress, sent at once. rsync lists the files as it goes: a complete list
# first (--no-inc-recursive) would give a percentage, but needs much more memory
options+=(--info=progress2 --outbuf=N)
if [ "$DRY_RUN" = true ]; then
    options+=(--dry-run --itemize-changes)
fi

for folder in "$@"; do
    echo "=== $folder ($(date '+%F %T')) ==="
    if ! mounted; then
        echo "ERROR the destination $DST is not mounted"
        finish 1
    fi
    if ! is_real "$folder" || ! is_real _deleted; then
        echo "FAILED $folder: a link in $DST leads elsewhere"
        status=1
        continue
    fi
    # An empty source usually means that the disk is not mounted
    if [ -z "$(ls -A "$SRC/$folder" 2> /dev/null)" ]; then
        echo "SKIP $folder: missing or empty in $SRC"
        status=1
        continue
    fi
    # The folder can be a link to the backup disk, which would then be copied into itself
    from="$(realpath "$SRC/$folder")/" to="$(realpath "$DST")/"
    if [[ "$from" == "//" || "$from" == "$to"* || "$to" == "$from"* ]]; then
        echo "FAILED $folder: it is a link that leads to the destination"
        status=1
        continue
    fi
    filters=()
    for path in "${excluded[@]}"; do
        [[ "$path" == "$folder/"* ]] || continue
        path="${path#"$folder"}"
        # A name, not a pattern. rsync reads \ as an escape only when there is a wildcard
        if [[ "$path" == *[*?[]* ]]; then
            path="${path//[*?[\\]/\\&}"
        fi
        filters+=("--exclude=$path")
    done
    mkdir_failed=false
    if [ "$DRY_RUN" != true ]; then
        # rsync creates only the last folder of the path
        mkdir -p "$DST/$folder" || mkdir_failed=true
    fi
    rc=1
    if [ "$mkdir_failed" = false ]; then
        rc=0
        bin=()
        if [[ " ${options[*]} " == *" --backup "* ]]; then
            bin=("--backup-dir=$DST/_deleted/$stamp/$folder")
        fi
        rsync "${options[@]}" "${bin[@]}" "${filters[@]}" "$SRC/$folder/" "$DST/$folder/" || rc=$?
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

# Only after a complete backup, and only folders named by this script. The name gives the date,
# because rsync keeps the original file dates
if [ "$status" = 0 ] && [ "$DRY_RUN" != true ] && [ "$KEEP_DAYS" -gt 0 ]; then
    limit=$(date -d "@$(($(date +%s) - KEEP_DAYS * 86400))" +%F)
    for old in "$DST"/_deleted/*; do
        name="${old##*/}"
        if [[ "$name" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{6}$ && "${name%_*}" < "$limit" ]]; then
            echo "Removing the deleted files of $name"
            rm -rf "$old"
        fi
    done
fi

finish "$status"
