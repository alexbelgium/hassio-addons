#!/usr/bin/env bashio
# shellcheck shell=bash
set -e

##############
# Launch App #
##############
# gazpar2mqtt reads a configuration.yaml and a secrets.yaml. The image's templates take every
# value from environment variables (GRDF_USERNAME, GRDF_PASSWORD, GRDF_PCE_IDENTIFIER, MQTT_*),
# set through the CONFIG_LOCATION file or env_vars. Own files next to CONFIG_LOCATION win.
CONFIGDIR="$(dirname "$(bashio::config 'CONFIG_LOCATION')")"
CONFIG="/app/configuration.template.yaml"
SECRETS="/app/secrets.template.yaml"
if [ -f "$CONFIGDIR/configuration.yaml" ]; then CONFIG="$CONFIGDIR/configuration.yaml"; fi
if [ -f "$CONFIGDIR/secrets.yaml" ]; then SECRETS="$CONFIGDIR/secrets.yaml"; fi

echo " "
echo "Starting the app with $CONFIG and $SECRETS"
echo " "

cd /app
python3 -m gazpar2mqtt --config "$CONFIG" --secrets "$SECRETS" || echo "The app has crashed. Are you sure you entered the correct config options?"
