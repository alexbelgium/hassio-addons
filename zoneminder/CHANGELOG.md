## 1.38.6.3 (2026-12-22)

- ⚠ Fix: recordings were lost at each restart or update of the add-on, because ZoneMinder saved them in a temporary folder of the container. With the built-in database, new recordings are now saved in `addons_config/zoneminder/events`, in the add-on config folder (`/app_configs/xxx-zoneminder`)
- **Before you update: download the recordings you want to keep** (Export in the ZoneMinder events page). The update removes the old container, and with it the recordings made since the last start. The add-on cannot save them for you
- Recordings now use space on your disk until ZoneMinder deletes them, and are included in backups of the add-on. Check the `PurgeWhenFull` filter in ZoneMinder. Storage areas with another path are not changed
- With an external database, the add-on does not change the path: set the default storage to `/config/addons_config/zoneminder/events` yourself, in ZoneMinder under Options > Storage

## 1.38.6.2 (2026-12-22)

- Fix: version 1.38.6.1 did not copy the old data and started on an empty database. The copy now runs at the next start: the old files in `/homeassistant/addons_config/zoneminder` were never changed
- If you already started 1.38.6.1, what it recorded since then is not merged. It is kept next to the copied data, in a folder ending in `.from_1.38.6.1`, which you can delete once everything is back

## 1.38.6.1 (2026-12-19)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-zoneminder`), which is included in the app's backups. The files are copied at first start to the same path, after checking there is enough free disk space; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 1.38.6 (2026-10-10)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)
 
## 1.38.4 (2026-08-13)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)

## 1.38.3 (2026-05-30)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)

## 1.38.1-1 (2026-05-10)
- Fix MariaDB connection on HAOS >=17.3 by forcing IPv4 host resolution (#2688)

## 1.38.1 (2026-02-21)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)

## 1.38.0 (2026-02-14)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)
## 1.38.0 (07-02-2026)
- Minor bugs fixed

## 1.36.37-2 (2026-01-03)
- Fix MariaDB addon defaults and migrate legacy database name when detected
- Ensure MySQL data directory is created with correct ownership

## 1.36.37 (2025-12-23)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 1.36.36 (2025-10-11)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)

## 1.36.35 (2024-10-26)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)

## 1.36.34 (2024-08-17)
- Update to latest version from zoneminder-containers/zoneminder-base (changelog : https://github.com/zoneminder-containers/zoneminder-base/releases)

## 1.36.33-3 (2023-06-30)

- Minor bugs fixed
- Fix https://github.com/alexbelgium/hassio-addons/issues/884

## 1.36.33 (2023-03-04)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.36 (2023-02-11)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.35 (2023-01-29)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.34 (2023-01-07)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.33 (2022-12-31)

- Update to latest version from zoneminder-containers/zoneminder-base
- WARNING : update to supervisor 2022.11 before installing

## 1.36.32 (2022-11-22)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.31 (2022-10-20)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.29 (2022-10-13)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.28 (2022-10-08)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.26 (2022-09-20)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.25 (2022-09-01)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.24 (2022-08-09)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.21 (2022-07-26)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.20 (2022-07-16)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.19 (2022-06-11)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.18 (2022-06-06)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.17 (2022-06-04)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.16 (2022-05-31)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.15 (2022-05-14)

- Update to latest version from zoneminder-containers/zoneminder-base
- Feature : set image location from addon options

## 1.36.14 (2022-04-07)

- Update to latest version from zoneminder-containers/zoneminder-base

## 1.36.13 (2022-04-02)

- Update to latest version from zoneminder-containers/zoneminder-base
- Add codenotary sign
- Initial release
