#!/usr/bin/env bash
# shellcheck shell=bash
# Probe PostgreSQL itself, not the PID of the wrapper that launches it:
# gosu changes credentials, and restricted containers may lack CAP_KILL.
# A failed signal probe does not establish that the database process exited.
set -euo pipefail

host="${1:?host required}"
port="${2:?port required}"
user="${3:?user required}"
attempts="${4:-60}"
interval="${5:-2}"

for ((try=1; try<=attempts; try++)); do
    if pg_isready -h "$host" -p "$port" -U "$user" > /dev/null 2>&1; then
        exit 0
    fi
    if [ "$try" -lt "$attempts" ]; then
        echo "PostgreSQL is starting up... ($try/$attempts)"
        sleep "$interval"
    fi
done
exit 1
