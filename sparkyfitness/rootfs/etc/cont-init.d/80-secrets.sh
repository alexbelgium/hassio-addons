#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# The server refuses to start without these and never generates them itself. They
# must never change once used: the encryption key protects stored provider
# credentials, the auth secret signs every session and 2FA secret.
ensure_secret() {
    local name="$1" generator="$2" file="/config/secrets/$1"
    if bashio::config.has_value "$name"; then
        # Keep a copy (the exported value, with any !secret resolved), so clearing
        # the option later restores this value instead of generating a new one.
        # Never replace a saved value with an empty one.
        if [ -n "${!name:-}" ]; then
            (umask 077 && printf '%s' "${!name}" > "$file")
        fi
        return 0
    fi
    if [ ! -s "$file" ]; then
        bashio::log.warning "${name} is not set, generating one in ${file}"
        (umask 077 && $generator | tr -d '\n' > "$file")
    fi
    bashio::app.option "$name" "$(cat "$file")"
}

ensure_secret SPARKY_FITNESS_API_ENCRYPTION_KEY "openssl rand -hex 32"
ensure_secret BETTER_AUTH_SECRET "openssl rand -base64 32"
ensure_secret SPARKY_FITNESS_APP_DB_PASSWORD "openssl rand -hex 24"

if bashio::config.true 'USE_EXTERNAL_DB'; then
    for name in SPARKY_FITNESS_DB_HOST SPARKY_FITNESS_DB_PASSWORD; do
        if ! bashio::config.has_value "$name"; then
            bashio::log.fatal "USE_EXTERNAL_DB is enabled but ${name} is not set"
            exit 1
        fi
    done
else
    ensure_secret SPARKY_FITNESS_DB_PASSWORD "openssl rand -hex 24"
fi
