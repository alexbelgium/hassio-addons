#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

#################
# NGINX SETTING #
#################
declare ingress_interface
declare ingress_port
declare ingress_entry

ingress_port=$(bashio::app.ingress_port)
ingress_interface=$(bashio::app.ip_address)
ingress_entry=$(bashio::app.ingress_entry)
sed -i "s/%%port%%/${ingress_port}/g" /etc/nginx/servers/ingress.conf
sed -i "s/%%interface%%/${ingress_interface}/g" /etc/nginx/servers/ingress.conf
sed -i "s|%%ingress_entry%%|${ingress_entry}|g" /etc/nginx/servers/ingress.conf

# The web files carry a /__PATH_PREFIX__ placeholder that upstream's start.sh
# fills with BASE_PATH. Ingress gets its own copy filled with the ingress entry,
# so the direct port keeps working at its root.
rm -rf /var/www/ingress
mkdir -p /var/www/ingress
cp -R /opt/app/apps/server/dist/ui/. /var/www/ingress/
find /var/www/ingress -type f -exec sed -i "s|/__PATH_PREFIX__|${ingress_entry}|g" {} +
