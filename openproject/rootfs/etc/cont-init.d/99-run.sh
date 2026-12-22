#!/usr/bin/env bashio

bashio::log.info "Starting OpenProject"

# OpenProject reads SECRET_KEY_BASE and refuses to start with a well-known value, such as the one
# of its own image. Use the add-on option, or else a random key kept in /data
known_keys='^(|addon_secret|OVERWRITE_ME|secret)$'
if [[ "${SECRET_KEY_BASE:-}" =~ $known_keys ]]; then
    SECRET_KEY_BASE="${OPENPROJECT_SECRET_KEY_BASE:-}"
    if [[ "$SECRET_KEY_BASE" =~ $known_keys ]]; then
        bashio::log.info "OPENPROJECT_SECRET_KEY_BASE is not set to a private value: using the random key in /data/secret_key_base"
        if [ ! -s /data/secret_key_base ]; then
            (umask 077 && openssl rand -hex 64 > /data/secret_key_base)
        fi
        SECRET_KEY_BASE="$(cat /data/secret_key_base)"
    fi
    export SECRET_KEY_BASE
fi

# Ensure persistence for PGDATA and asset folders
for folder in pg assets; do
    mkdir -p /data/"$folder"
    if [ -d /config/"$folder" ] && [ "$(ls -A /config/"$folder"/)" ]; then
        # Copy only if source is non-empty
        cp -rf /config/"$folder"/. /data/"$folder"/
        rm -rf /config/"$folder"
    fi
    chmod 700 /data/"$folder"
done

echo "Setting permissions"
mkdir -p /data/assets/files
chown -R postgres:postgres /data

cd /app || true

exec ./docker/prod/entrypoint.sh ./docker/prod/supervisord
