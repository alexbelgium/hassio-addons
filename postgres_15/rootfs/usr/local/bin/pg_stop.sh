#!/usr/bin/env bash
# shellcheck shell=bash
# Startup can select a nested data directory and fall back to an older server major.
set -euo pipefail
[ -s /run/postgres-active-data ] || exit 0
data="$(cat /run/postgres-active-data)"
[ -s "$data/PG_VERSION" ] && [ -f "$data/postmaster.pid" ] || exit 0
major="$(cat "$data/PG_VERSION")"
[[ "$major" =~ ^[0-9]+$ ]] || exit 1
gosu postgres "/usr/lib/postgresql/$major/bin/pg_ctl" -D "$data" -m fast stop
