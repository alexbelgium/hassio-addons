# Home assistant add-on: Transmission Openvpn


I maintain this and other Home Assistant add-ons in my free time: keeping up with upstream changes, HA changes, and testing on real hardware takes a lot of time (and some money). I use around 5-10 of my >110 addons so regularly I install test machines (and purchase some test services such as vpn) that I don't use myself to troubleshoot and improve the addons

If this add-on saves you time or makes your setup easier, I would be very grateful for your support!

[![Buy me a coffee][donation-badge]](https://www.buymeacoffee.com/alexbelgium)
[![Donate via PayPal][paypal-badge]](https://www.paypal.com/donate/?hosted_button_id=DZFULJZTP3UQA)

## Addon informations

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Ftransmission_openvpn%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Ftransmission_openvpn%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Ftransmission_openvpn%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/weekly-supelinter.yaml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/weekly-supelinter.yaml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

[donation-badge]: https://img.shields.io/badge/Buy%20me%20a%20coffee-%23d32f2f?logo=buy-me-a-coffee&style=flat&logoColor=white
[paypal-badge]: https://img.shields.io/badge/Donate%20via%20PayPal-0070BA?logo=paypal&style=flat&logoColor=white

_Thanks to everyone having starred my repo! To star it click on the image below, then it will be on top right. Thanks!_

[![Stargazers repo roster for @alexbelgium/hassio-addons](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/.github/stars2.svg)](https://github.com/alexbelgium/hassio-addons/stargazers)

![downloads evolution](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/transmission_openvpn/stats.png)

## ⚠ Configuration moved to the app config folder

From version v5.5.2.2, this app keeps its configuration in its own app config folder (`/app_configs/xxx-transmission-openvpn`, shown as `addon_configs` in the Samba or File editor apps), which is included in this app's own backups. At its first start it copies your existing files from the folder set in the `TRANSMISSION_HOME` option (by default `/homeassistant/addons_config/transmission`) into that folder, together with your custom script from `/homeassistant/addons_autoscripts` if you had one. Then the `TRANSMISSION_HOME` option is changed to the new folder (by default `/config`) and the app restarts once. Nothing is overwritten and the old files are left unchanged, so you can check the app first and delete them later.

- **The Home Assistant config folder is now read-only** for this app. It is still read for `!secret` values in `secrets.yaml`.
- **Other options pointing to `/homeassistant/...` or `/config/addons_config/...`** must be changed to a path in `/config` (this app's folder), `/share` or `/media`.
- **If a file could not be copied**, or a different file with the same name is already there, the log lists it and the app stops instead of starting with incomplete data. Fix the cause and start the app again: the copy is retried.
- **Paths saved inside the app settings** that still point to `/config/addons_config/...` are listed in the log after the copy. Change them in the app.
- **To copy again**, stop the app, delete `.migrated_from_homeassistant` from its app config folder, then start it. Files already there are kept. Only do this when the first copy did not complete: a file the app has changed since then differs from the old one, so the app would stop.

## About

Transmission is a bittorrent client.
This addon is based on the [Haugene docker image](https://github.com/haugene/docker-transmission-openvpn).

## Installation

The installation of this add-on is pretty straightforward and not different in
comparison to installing any other Hass.io add-on.

1. Add my add-ons repository to your home assistant instance (in supervisor addons store at top right, or click button below if you have configured my HA)
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install this add-on.
1. Click the `Save` button to store your configuration.
1. Start the add-on.
1. Check the logs of the add-on to see if everything went well.
1. Carefully configure the add-on to your preferences, see the official documentation for for that.

## Configuration

Use the add-on `env_vars` option to pass extra environment variables (uppercase or lowercase names). See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

Options : see https://github.com/haugene/docker-transmission-openvpn for documentation

For setting a custom openvpn file (even if using AIRVPN), you should set OPENVPN_PROVIDER to "custom", then reference your ovpn file in your "OPENVPN_CONFIG". For example, if AIRVPN has provided to you an *.ovpn filed named AIRVPN.ovpn, you need to install an addon such as Filebrowser, go in the openvpn folder of this app's config folder (`/config/openvpn`, shown as `addon_configs/xxx-transmission-openvpn/openvpn` in the Samba or File editor apps) and put the AIRVPN.ovpn here. Then, in the addon option you need to write "AIRVPN" in the "OPENVPN_CONFIG" option

Complete transmission options are in this app's config folder (`/config`, make sure addon is stopped before modifying it as Transmission writes its ongoing values when stopping and could erase your changes)

WEBPROXY_ENABLED : the webproxy is enabled by default on port 8118 but can be disabled using the addon option "WEBPROXY_ENABLED". More informations : https://haugene.github.io/docker-transmission-openvpn/web-proxy/ (thanks @tutorempire)

Local drives : the `localdisks` option mounts drives by name or label (e.g. `sda1,MYNAS`) at `/mnt/<name>`. Add a folder after the drive to mount only that folder, e.g. `MYNAS/public` mounts only that folder, at `/mnt/MYNAS/public`. Folder mounts need an add-on version released after 2026-09-19.

Webui can be found at `<your-ip>:9091`.

[repository]: https://github.com/alexbelgium/hassio-addons


