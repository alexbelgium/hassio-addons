#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Define home
HOME="/config"
mkdir -p $HOME
chmod -R 777 $HOME
