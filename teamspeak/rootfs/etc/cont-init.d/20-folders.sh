#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Data remanence for /teamspeak/save
if [ -d /teamspeak ]; then
    cp -rn /teamspeak/* /data
    rm -r /teamspeak
    ln -sf /data /teamspeak
    chmod -R 777 /teamspeak
fi

# /teamspeak is a link, and "chown -R" on a link without a final slash does not reach the files behind it:
# at first start the server could not write to its database
sed -i -E 's|(chown.* /teamspeak)$|\1/|' /data/sh/*.sh

#chown -R PUID:PGID /data
chmod -R 777 /data
