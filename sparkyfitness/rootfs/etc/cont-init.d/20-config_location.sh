#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Everything SparkyFitness persists lives in the add-on's own config folder
mkdir -p /config/uploads /config/backup /config/secrets
chmod 700 /config/secrets
