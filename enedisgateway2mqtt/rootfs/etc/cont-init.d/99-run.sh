#!/usr/bin/env bashio
# shellcheck shell=bash
set -e

if [ ! -e /data/secret_key ]; then
    # Hex cannot contain the words that upstream rejects, such as "test".
    secret_key=$(python -c 'import secrets; print(secrets.token_hex(32))')
    (umask 077; printf '%s\n' "$secret_key" > /data/secret_key)
fi

if ! bashio::config.has_value 'MED_CLIENT_ID' || ! bashio::config.has_value 'MED_CLIENT_SECRET'; then
    bashio::log.warning "Set MED_CLIENT_ID and MED_CLIENT_SECRET in the add-on options to synchronize your meters."
    bashio::log.warning "Create a V2 account and grant Enedis consent at https://www.v2.myelectricaldata.fr"
    bashio::log.warning "See the migration steps in https://github.com/alexbelgium/hassio-addons/blob/master/enedisgateway2mqtt/README.md"
fi
