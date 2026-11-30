#!/usr/bin/env bash
# shellcheck shell=bash

# The server is deliberately down while the cluster is upgraded to a new PostgreSQL major, which
# can outlast the start period: reporting unhealthy would have the watchdog restart it halfway
[ ! -e /run/postgres_upgrading ] || exit 0

# Without bashio, which loads its whole library: this runs every few seconds
mapfile -t OPTIONS < <(jq -r '.POSTGRES_USER // "", .POSTGRES_DB // ""' /data/options.json)
POSTGRES_USER="${OPTIONS[0]:-postgres}"
POSTGRES_DB="${OPTIONS[1]:-$POSTGRES_USER}"

pg_isready --dbname="${POSTGRES_DB}" --username="${POSTGRES_USER}" || exit $?
