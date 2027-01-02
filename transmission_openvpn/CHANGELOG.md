 
## v5.5.3 (2027-01-02)
- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)
## v5.5.2.3 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## v5.5.2.2 (2026-12-13)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-transmission-openvpn`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## v5.5.2.1 (2026-11-17)

- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Startup log masks options whose name contains pass, token, secret or key, and env_vars; with auto_restart, /env.sh (which holds the environment including OPENVPN_PASSWORD) is now readable by root only (600 instead of 755)

- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## v5.5.2 (2026-08-22)
- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)
 
## v5.5.1 (2026-08-08)
- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)
 
## v5.4.2 (2026-08-01)
- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)

## v5.4.1 (2026-03-28)
- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)

## v5.4.0-2 (2026-03-16)

- Fix: Replace update-resolv-conf script that uses systemd-resolved (unavailable in containers) with one that directly updates /etc/resolv.conf

## v5.4.0 (2026-03-14)
- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## v5.3.2 (2025-05-31)

- Update to latest version from haugene/docker-transmission-openvpn (changelog : https://github.com/haugene/docker-transmission-openvpn/releases)

## v5.3.1-6 (2023-12-29)

- Minor bugs fixed
- BREAKING CHANGE FOR CUSTOM VPN : if you are using a custom VPN provider, you must remove OPENVPN_CUSTOM_PROVIDER from your addon option and instead set OPENVPN_PROVIDER to "custom", then reference your ovpn file in your "OPENVPN_CONFIG". For example, if AIRVPN has provided to you an \*.ovpn filed named AIRVPN.ovpn, you need to install an addon such as Filebrowser, go in the /config/addons_config/transmission/openvpn folder and put the AIRVPN.ovpn here. Then, in the addon option you need to write "AIRVPN" in the "OPENVPN_CONFIG" option
- Removed (not used anymore) : "OPENVPN_CUSTOM_PROVIDER", "OPENVPN_CUSTOM_PROVIDER_OVPN_LOCATION", "TRANSMISSION_V3_UPDATE"

## v5.3.1 (2023-12-09)

- Update to latest version from haugene/docker-transmission-openvpn

## v5.2.0-6 (2023-11-30)

- Minor bugs fixed
- Feat : activate incomplete dir by default if the addon option is activated https://github.com/alexbelgium/hassio-addons/issues/1107

## v5.2.0-5 (2023-11-29)

- Minor bugs fixed
- Fix : WEBPROXY starting

## v5.2.0-4 (2023-11-28)

- Minor bugs fixed
- Feat : addition of the WEBPROXY. It is enabled by default on port 8118 but can be disabled using the addon option "WEBPROXY_ENABLED". More informations : https://haugene.github.io/docker-transmission-openvpn/web-proxy/ (thanks @tutorempire)

## v5.2.0-2 (2023-11-28)

- Feat : addition of custom environement variable through the 01-config_yaml.sh logic. Further infos : https://github.com/alexbelgium/hassio-addons/wiki/Addons-feature:-add-env-variables

## v5.2.0 (2023-09-09)

- Update to latest version from haugene/docker-transmission-openvpn

## v5.1.0-3 (2023-09-04)

- Minor bugs fixed
- Fix https://github.com/alexbelgium/hassio-addons/issues/978

## v5.1.0 (2023-09-02)

- Update to latest version from haugene/docker-transmission-openvpn
- Fix : allow custom providers with names based on mullvad
- Feat : cifsdomain added

## v5.0.2 (2023-04-21)

- Update to latest version from haugene/docker-transmission-openvpn

## v5.0.0 (2023-04-15)

- Update to latest version from haugene/docker-transmission-openvpn
- Implemented healthcheck
- Mullvad fix @Blogshot
- WARNING : update to supervisor 2022.11 before installing

## v4.3.2 (2022-11-19)

- Update to latest version from haugene/docker-transmission-openvpn
- BREAKING CHANGE : update your "LOCAL_NETWORK" from "192.168.178.0/16" to "192.168.178.0/24"

## 4.2 (2022-11-11)

- Update to latest version from haugene/docker-transmission-openvpn
- Auto addon restart if tunnel down
- If no ui after install, please delete your settings.json file and restart
- Allows changing default download folder without deleting settings.json
- Optional transmission v3 (remove and readd torrents)
- Allow using custom ovpn file

## 4.0 (2022-06-02)

- Update to latest version from haugene/docker-transmission-openvpn
- Initial build
