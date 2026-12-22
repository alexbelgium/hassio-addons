 
## 0.6.28.1 (2026-12-22)
- Fix: the app did not start (`PermissionError: [Errno 13] Permission denied: '/.env'`) when `PUID` was set to anything other than 0. The generated `/.env` now belongs to the configured `PUID`/`PGID` and stays closed to other users (https://github.com/alexbelgium/hassio-addons/issues/3401)

## 0.6.28 (2026-12-19)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Migrate legacy add-on configuration map names to current app configuration terminology.

## 0.6.27.5 (2026-09-19)
- New: optional `login_with_ha_user` option. When enabled, Ingress logs you into calibre-web as your Home Assistant username, which the Supervisor forwards with every ingress request, instead of the fixed `ingress_user`. A calibre-web account with the same name must exist; otherwise the normal calibre-web login page is shown. Off by default, so existing installs keep logging in as `ingress_user` exactly as before (https://github.com/alexbelgium/hassio-addons/issues/3072)
 
## 0.6.27.4 (2026-09-04)
- Fix: Kobo sync could not be enabled, failing with "Kepubify binary not found" even when the path was set by hand. The LinuxServer base image installs the converter as `/usr/bin/kepubify` with `curl -o`, which leaves it mode 0644 and gives it a name calibre-web does not accept : `binary_helper.py` only takes `kepubify-linux-64bit` or `kepubify-linux-32bit`, and only when `os.access(X_OK)` passes. The addon now makes the binary executable and publishes it as `/opt/kepubify/kepubify-linux-64bit`, the directory calibre-web's own autodetection already probes, so the path is filled in without any manual step (https://github.com/alexbelgium/hassio-addons/issues/3040)
- Fix: on installs created before that change, calibre-web had already run its autodetection once, found nothing usable and stored an empty path, and it never retries. An empty path is now reset so calibre-web detects the converter itself at the next start. A path set by hand is left alone
- Fix: `/usr/bin` also keeps working as a converter path, so the setting stored by anyone who applied the manual `ln -sf /usr/bin/kepubify /usr/bin/kepubify-linux-64bit` workaround keeps resolving after the update instead of silently breaking again

## 0.6.27.3 (2026-08-30)
- Doc: explain in the README that Calibre-Web's optional extras (metadata, kobo, gdrive, gmail, goodreads, ldap, oauth, comics) are already installed by the LinuxServer base image, that `pip install calibreweb[...]` inside the container is useless and not persistent, and that the cover fields on the Edit Metadata page are gated on `Enable Uploads` plus the user's `Upload` permission (https://github.com/alexbelgium/hassio-addons/issues/1143)
- Fix: remove the Dockerfile step that claimed to install the Calibre binaries into `/opt/calibre`. There is no `wget` in the image, so the command failed silently and left the layer empty; the binaries are and were provided at start by the default `linuxserver/mods:universal-calibre` docker mod

## 0.6.27.2 (2026-08-23)
- Fix: trust the whole supervisor network range for the ingress auth header instead of the addon's own address, which changes across restarts. The list is only written when that range is missing, so an entry added in the calibre-web admin page is no longer erased on every start (https://github.com/alexbelgium/hassio-addons/pull/3010)

## 0.6.27.1 (2026-08-23)
- Fix: Ingress login was rejected since 0.6.27, which only accepts the reverse proxy auth header from trusted source addresses. The addon now adds its own ip to that list (https://github.com/alexbelgium/hassio-addons/issues/3003)

## 0.6.27 (2026-08-13)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)

## 0.6.26-2 (2026-04-06)
- Fix: Install calibre (calibredb) at build time to fix 500 error when downloading books

## 0.6.26 (2026-02-07)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 0.6.25 (2025-08-30)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)
## 0.6.24-10 (2025-05-28)
- Fix migration script
- Allow access to Calibre folder through /app_configs/xxx-Calibre

## 0.6.24 (2024-11-23)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)

## 0.6.23 (2024-08-10)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)

## 0.6.22 (2024-07-13)
- Update to latest version from linuxserver/docker-calibre-web (changelog : https://github.com/linuxserver/docker-calibre-web/releases)

## 0.6.21-7 (2024-01-12)

- Minor bugs fixed
## 0.6.21-5 (2024-01-12)

- ⚠ MAJOR CHANGE : switch to the new config logic from homeassistant. Your configuration files will have migrated from /config/hassio_addons/calibre-web to a folder only accessible from my Filebrowser addon called /app_configs/something-calibre-web. This avoids the addon to mess with your homeassistant configuration folder, and allows to backup the options. Migration of data, custom configs, and custom scripts should be automatic. Please be sure to update all your links however ! For more information, see here : https://developers.home-assistant.io/blog/2023/11/06/public-addon-config/ https://github.com/alexbelgium/hassio-addons/issues/1177

## 0.6.21-2 (2023-11-05)

- Minor bugs fixed
- Fix : https://github.com/alexbelgium/hassio-addons/issues/1050 @klassm

## 0.6.21 (2023-10-28)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20 (2023-08-26)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls225 (2023-08-26)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls224 (2023-08-19)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls222 (2023-08-12)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls221 (2023-08-05)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls220 (2023-07-23)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls219 (2023-07-22)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls218 (2023-07-15)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls217 (2023-07-08)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls216 (2023-07-01)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls215 (2023-06-24)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls214 (2023-06-17)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls213 (2023-06-10)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls212 (2023-06-03)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls211-2 (2023-05-30)

- Minor bugs fixed
- Fix : allow app to start on clean install @PaulAmor https://github.com/alexbelgium/hassio-addons/issues/850

## 0.6.20-ls211 (2023-05-27)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls210 (2023-05-19)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls209 (2023-05-13)

- Update to latest version from linuxserver/docker-calibre-web
- Feat : cifsdomain added

## 0.6.20-ls208-2 (2023-05-06)

- Minor bugs fixed

## 0.6.20-ls208 (2023-05-06)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls207-6 (2023-05-05)

- Minor bugs fixed

## 0.6.20-ls207-3 (2023-05-05)

- Minor bugs fixed

## 0.6.20-ls207-2 (2023-05-05)

- Minor bugs fixed
- Add libnss3 https://github.com/alexbelgium/hassio-addons/issues/824

## 0.6.20-ls207 (2023-04-23)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls206 (2023-04-21)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls205 (2023-04-15)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls203 (2023-04-01)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.20-ls202 (2023-03-31)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls200 (2023-03-24)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls199 (2023-03-18)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls198 (2023-03-11)

- Update to latest version from linuxserver/docker-calibre-web
- Implemented healthcheck

## 0.6.19-ls197 (2023-03-04)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls196 (2023-02-25)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls195 (2023-02-19)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls194 (2023-02-04)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls193 (2023-01-28)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls192 (2023-01-14)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls191 (2022-12-31)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls190 (2022-12-25)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls189 (2022-12-17)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls187 (2022-12-10)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls186 (2022-12-01)

- Update to latest version from linuxserver/docker-calibre-web
- WARNING : update to supervisor 2022.11 before installing

## 0.6.19-ls185 (2022-11-26)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls184 (2022-11-19)

- Update to latest version from linuxserver/docker-calibre-web
- Use nobrl (#556)

## 0.6.19-ls183 (2022-11-11)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls182 (2022-11-02)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls181 (2022-10-27)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls180 (2022-10-25)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls179 (2022-10-20)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls178 (2022-10-13)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls177 (2022-10-06)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls176 (2022-09-28)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls175 (2022-09-22)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls174 (2022-09-15)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls173 (2022-09-09)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls172 (2022-08-25)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls171 (2022-08-11)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.19-ls170 (2022-08-04)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls170 (2022-07-28)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls169 (2022-07-16)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls168 (2022-07-14)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls167 (2022-06-30)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls166 (2022-06-23)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls165 (2022-06-16)

- Update to latest version from linuxserver/docker-calibre-web
- Feat : ingress autologin (thanks @met67)

## 0.6.18-ls164 (2022-06-09)

- Update to latest version from linuxserver/docker-calibre-web
- Fix : ingress (with @met67)

## 0.6.18-ls163 (2022-05-26)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls162 (2022-05-19)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls161 (2022-05-11)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls160 (2022-05-05)

- Update to latest version from linuxserver/docker-calibre-web

## 0.6.18-ls159 (2022-05-03)

- Update to latest version from linuxserver/docker-calibre-web

## v5.41.0-ls158 (2022-04-29)

- Update to latest version from linuxserver/docker-calibre-web

## 5.41.0 (2022-04-29)

- Update to latest version from linuxserver/docker-calibre-web
- Initial release
