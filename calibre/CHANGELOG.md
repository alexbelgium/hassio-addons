 
## 9.22.0 (2027-01-02)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.21.0 (2026-12-19)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
## 9.20.0.1 (2026-12-11)
- Support both legacy nginx and native Selkies 2.3+ upstream images, including the native WM startup fix from Claude Desktop (#3349). Ingress uses the existing HTTP port 8080; HTTPS 8181, content server 8081 and wireless 9090 remain unchanged. The health check accepts an authentication challenge from a password-protected listener. PASSWORD also protects ingress on the shared HTTP listener.

 
## 9.20.0 (2026-12-05)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.19.0 (2026-11-22)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
## 9.18.0.1 (2026-11-17)

- PASSWORD: the abc account password is no longer deleted before being set, so a failure keeps the previous password instead of leaving the account without one

## 9.18.0 (2026-11-06)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.17.0 (2026-10-24)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.16.0 (2026-10-10)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 9.15.0 (2026-09-19)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 9.14.0 (2026-08-29)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.13.0 (2026-08-08)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.12.0 (2026-08-01)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.11.0 (2026-07-04)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
 
## 9.10.0 (2026-06-27)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.9.0 (2026-05-30)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.8.0 (2026-05-02)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.7.0 (2026-04-11)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.6.0 (2026-03-28)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.5.0 (2026-03-14)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.4.0 (2026-02-28)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.3.1 (2026-02-23)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.3.0 (2026-02-21)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.2.1 (2026-02-07)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.1.0 (2026-02-01)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 9.0.0 (2026-01-30)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.16.2 (2025-12-13)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.16.1 (2025-12-06)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.15.0 (2025-11-22)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
## 8.14.0-4 (2025-11-16)
- Minor bugs fixed
## 8.14.0-2 (2025-11-15)
- Minor bugs fixed

## 8.14.0 (2025-11-08)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "8.13.0" (2025-10-18)
- Minor bugs fixed

## 8.13.0 (2025-10-18)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
## 8.12.0-2 (2025-10-10)
- Minor bugs fixed

## 8.12.0 (2025-10-04)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.11.1 (2025-09-27)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.10.0 (2025-09-06)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
## 8.9.0-7 (2025-08-23)
- https required for ingress

## 8.9.0 (2025-08-23)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.8.0 (2025-08-09)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.7.0 (2025-07-18)
- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)
## 8.6.0 (2025-07-12)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.5.0 (2025-06-21)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.4.0 (2025-05-10)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.3.0 (2025-04-19)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.2.100 (2025-04-12)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.2.1 (2025-04-05)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.1.1 (2025-03-29)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 8.0.1 (2025-03-22)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.26.0 (2025-02-15)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.25.0 (2025-02-08)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.24.0 (2025-01-11)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.23.0 (2024-12-21)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.22.0 (2024-11-30)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.21.0 (2024-11-09)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.20.0 (2024-10-19)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.19.0 (2024-09-28)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.18.0 (2024-09-14)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.17.0 (2024-08-24)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.16.0 (2024-08-03)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.15.0 (2024-07-20)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.14.0 (2024-07-13)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.13.0 (2024-06-29)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.12.0 (2024-06-01)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.11.0 (2024-05-25)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.10.0 (2024-05-04)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.9.0 (2024-04-20)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.8.0 (2024-04-06)

- Update to latest version from linuxserver/docker-calibre (changelog : https://github.com/linuxserver/docker-calibre/releases)

## 7.7.0 (2024-03-16)

- Update to latest version from linuxserver/docker-calibre

## 7.6.0-2 (2024-03-14)

- Fix KasmVNC https://github.com/alexbelgium/hassio-addons/issues/1301

## 7.6.0 (2024-03-02)

- Update to latest version from linuxserver/docker-calibre

## 7.5.1 (2024-02-10)

- Update to latest version from linuxserver/docker-calibre

## 7.4.0 (2024-01-20)

- Update to latest version from linuxserver/docker-calibre

## 7.3.0 (2024-01-06)

- Update to latest version from linuxserver/docker-calibre
- BREAKING CHANGE : please relink your library according to https://github.com/alexbelgium/hassio-addons/issues/1154#issuecomment-1879182729
- ⚠ MAJOR CHANGE : switch to the new config logic from homeassistant. Your configuration files will have migrated from /config/hassio_addons/calibre to a folder only accessible from my Filebrowser addon called /app_configs/something-calibre. This avoids the addon to mess with your homeassistant configuration folder, and allows to backup the options. Migration of data, custom configs, and custom scripts should be automatic. Please be sure to update all your links however ! For more information, see here : https://developers.home-assistant.io/blog/2023/11/06/public-addon-config/ https://github.com/alexbelgium/hassio-addons/issues/1154

## 7.2.0 (2023-12-16)

- Update to latest version from linuxserver/docker-calibre

## 7.1.0 (2023-11-25)

- Update to latest version from linuxserver/docker-calibre

## 7.0.0 (2023-11-18)

- Update to latest version from linuxserver/docker-calibre

## 6.29.0-3 (2023-11-05)

- Minor bugs fixed
- Fix : ingress

## 6.29.0-2 (2023-11-05)

- Minor bugs fixed

## 6.29.0 (2023-10-20)

- Update to latest version from linuxserver/docker-calibre

## 6.28.1 (2023-10-11)

- Minor bugs fixed

## v6.28.0-ls241 (2023-10-07)

- Update to latest version from linuxserver/docker-calibre

## v6.27.0-ls240 (2023-09-30)

- Update to latest version from linuxserver/docker-calibre

## v6.27.0-ls239 (2023-09-23)

- Update to latest version from linuxserver/docker-calibre

## v6.26.0-ls238 (2023-09-16)

- Update to latest version from linuxserver/docker-calibre

## v6.26.0-ls237 (2023-09-09)

- Update to latest version from linuxserver/docker-calibre
- Feat : cifsdomain added

## v6.14.1-ls210 (2023-04-09)

- Minor bugs fixed

## v6.15.0-ls211 (2023-04-08)

- Update to latest version from linuxserver/docker-calibre

## v6.14.1-ls208 (2023-03-31)

- Update to latest version from linuxserver/docker-calibre

## v6.14.1-ls207 (2023-03-18)

- Update to latest version from linuxserver/docker-calibre

## v6.14.0-ls206 (2023-03-11)

- Update to latest version from linuxserver/docker-calibre
- Implemented healthcheck

## v6.13.0-ls204 (2023-03-04)

- Update to latest version from linuxserver/docker-calibre

## v6.13.0-ls204 (2023-02-21)

- Add wireless connection port

## v6.13.0-ls203 (2023-02-19)

- Update to latest version from linuxserver/docker-calibre

## v6.12.0-ls202 (2023-02-04)

- Update to latest version from linuxserver/docker-calibre

## v6.11.0-ls201 (2023-01-29)

- Update to latest version from linuxserver/docker-calibre

## v6.11.0-ls200 (2023-01-22)

- Update to latest version from linuxserver/docker-calibre

## v6.11.0-ls199 (2023-01-07)

- Update to latest version from linuxserver/docker-calibre

## v6.10.0-ls198 (2022-12-25)

- Update to latest version from linuxserver/docker-calibre

## v6.10.0-ls197 (2022-12-17)

- Update to latest version from linuxserver/docker-calibre

## v6.9.0-ls196 (2022-12-13)

- Update to latest version from linuxserver/docker-calibre

## v6.9.0-ls195 (2022-11-29)

- Update to latest version from linuxserver/docker-calibre
- WARNING : update to supervisor 2022.11 before installing

## v6.9.0-ls194 (2022-11-26)

- Update to latest version from linuxserver/docker-calibre

## v6.8.0-ls193 (2022-11-22)

- Update to latest version from linuxserver/docker-calibre

## v6.8.0-ls192 (2022-11-14)

- Update to latest version from linuxserver/docker-calibre

## v6.8.0-ls191 (2022-11-05)

- Update to latest version from linuxserver/docker-calibre

## v6.7.1-ls190 (2022-11-01)

- Update to latest version from linuxserver/docker-calibre

## v6.7.1-ls189 (2022-10-25)

- Update to latest version from linuxserver/docker-calibre

## v6.7.1-ls188 (2022-10-20)

- Update to latest version from linuxserver/docker-calibre

## v6.7.1-ls186 (2022-10-18)

- Update to latest version from linuxserver/docker-calibre

## v6.7.0-ls186 (2022-10-15)

- Update to latest version from linuxserver/docker-calibre

## v6.6.1-ls185 (2022-10-08)

- Update to latest version from linuxserver/docker-calibre

## v6.6.1-ls184 (2022-10-01)

- Update to latest version from linuxserver/docker-calibre

## v6.6.0-ls184 (2022-09-30)

- Update to latest version from linuxserver/docker-calibre

## v6.5.0-ls183 (2022-09-27)

- Update to latest version from linuxserver/docker-calibre

## v6.5.0-ls182 (2022-09-22)

- Update to latest version from linuxserver/docker-calibre

## v6.5.0-ls181 (2022-09-20)

- Update to latest version from linuxserver/docker-calibre

## v6.5.0-ls179 (2022-09-17)

- Update to latest version from linuxserver/docker-calibre

## v6.4.0-ls178 (2022-09-02)

- Update to latest version from linuxserver/docker-calibre

## v6.3.0-ls177 (2022-08-23)

- Update to latest version from linuxserver/docker-calibre

## v6.3.0-ls176 (2022-08-12)

- Update to latest version from linuxserver/docker-calibre

## v6.2.1-ls175 (2022-07-30)

- Update to latest version from linuxserver/docker-calibre

## v6.1.0-ls174 (2022-07-26)

- Update to latest version from linuxserver/docker-calibre

## v6.1.0-ls172 (2022-07-17)

- Update to latest version from linuxserver/docker-calibre

## v6.0.0-ls172 (2022-07-12)

- Update to latest version from linuxserver/docker-calibre

## v5.44.0-ls169 (2022-07-05)

- Update to latest version from linuxserver/docker-calibre

## v5.41.0-ls158 (2022-04-29)

- Update to latest version from linuxserver/docker-calibre

## 5.41.0 (2022-04-29)

- Update to latest version from linuxserver/docker-calibre
- Initial release
