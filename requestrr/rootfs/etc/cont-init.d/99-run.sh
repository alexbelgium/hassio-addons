#!/bin/bash

# Start nginx for ingress
nginx &

# Start app
bashio::log.info "Please run a first time the addon, then customize using my Filebrowser addon the config file created in /app_configs/db21ed7f_requestrr"
/root/Requestrr.WebApi -c /config
