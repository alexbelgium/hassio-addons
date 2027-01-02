 
## 3.8.2 (2027-01-02)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
 
## 3.8.1 (2026-12-26)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
## 3.7.6.2 (2026-12-23)

- Lower memory use (about 30 MB): the server is started directly, npm no longer stays in memory

## 3.7.6.1 (2026-12-13)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-joplin`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The "custom data location" warning is no longer shown for the default `data_location`
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 3.7.6 (2026-11-17)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
 
## 3.7.5 (2026-11-14)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
 
## 3.7.4 (2026-11-06)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
 
## 3.7.3 (2026-10-24)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
 
## 3.7.2.1 (2026-10-13)

- Add optional SSL: set `ssl: true` with `certfile`/`keyfile` from /ssl to serve the web interface over https on port 22300 (#3114)

## 3.7.2 (2026-09-12)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.7.1 (2026-05-22)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.6.1 (2026-04-23)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
## 3.5.2-3 (21-02-2026)
- Minor bugs fixed
## 3.5.2-2 (2025-12-28)
- Minor bugs fixed

## 3.5.2 (2025-12-20)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.5.2 (2025-12-22)
- Automatically clear stale migration locks for SQLite and PostgreSQL databases on startup to avoid blocked fresh installs
- Add database client utilities for unlocking migrations

## 3.5.1 (2025-12-06)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 3.4.4 (2025-09-27)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.4.3 (2025-09-13)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.4.2 (2025-08-23)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.4.1 (2025-07-19)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.3.13 (2025-04-05)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.3.4 (2025-03-08)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.3.3 (2025-03-01)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.3.2 (2025-02-21)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 3.0.1 (2024-07-27)
- Update to latest version from etechonomy/joplin-server (changelog : https://github.com/etechonomy/joplin-server/releases)

## 2.14.2 (2024-01-20)

- Update to latest version from etechonomy/joplin-server

## 2.14.1 (2023-12-23)

- Update to latest version from etechonomy/joplin-server

## 2.13.5 (2023-11-19)

- Update to latest version from etechonomy/joplin-server

## 2.13.4 (2023-11-18)

- Update to latest version from etechonomy/joplin-server

## 2.13.3 (2023-11-04)

- Update to latest version from etechonomy/joplin-server

## 2.13.2 (2023-10-20)

- Update to latest version from etechonomy/joplin-server

## 2.13.1 (2023-09-23)

- Update to latest version from etechonomy/joplin-server

## 2.12.1 (2023-07-15)

- Update to latest version from etechonomy/joplin-server

## 2.11.2 (2023-06-24)

- Update to latest version from etechonomy/joplin-server

## 2.11.1 (2023-05-19)

- Update to latest version from etechonomy/joplin-server
## 2.10.11-3 (2023-05-02)

- Minor bugs fixed
## 2.10.11-2 (2023-05-02)

- Minor bugs fixed
- Fix : healthcheck

## 2.10.11 (2023-03-18)

- Update to latest version from etechonomy/joplin-server

## 2.10.10 (2023-03-11)

- Update to latest version from etechonomy/joplin-server
- Implemented healthcheck

## 2.10.9 (2023-02-11)

- Update to latest version from etechonomy/joplin-server

## 2.10.5 (2022-12-31)

- Update to latest version from etechonomy/joplin-server

## 2.10.4 (2022-12-25)

- Update to latest version from etechonomy/joplin-server
- Breaking change: MAILER_SECURE replaced by MAILER_SECURITY
- WARNING : update to supervisor 2022.11 before installing
- Add access to systime

## 2.9.7 (2022-11-08)

- Update to latest version from etechonomy/joplin-server

## 2.9.5 (2022-10-13)

- Update to latest version from etechonomy/joplin-server
- Add codenotary sign
- Data location can be set either in /config, /data or /share
- FIX BUG : Allow sqlite persistance
- Default sqlite storage : /config/addons_config/joplin

## 2.7.4 (2022-02-12)

- Update to latest version from etechonomy/joplin-server

## 2.6.10 (2021-12-20)

- Update to latest version from laurent22/joplin
- Switch from "master" to "latest"

## 2.6.9 (2021-12-18)

- Update to latest version from laurent22/joplin
- New standardized logic for Dockerfile build and packages installation

## 2.5.12 (2021-11-08)

- Update to latest version from laurent22/joplin

## 2.5.10 (2021-11-02)

- Update to latest version from laurent22/joplin

## 2.5.8 (2021-10-31)

- Update to latest version from laurent22/joplin

## 2.4.12 (2021-10-14)

- Update to latest version from laurent22/joplin

## 2.4.9 (2021-09-30)

- Update to latest version from laurent22/joplin

## 2.4.8 (2021-09-16)

- Update to latest version from laurent22/joplin

## 2.4.6 (2021-09-15)

- Update to latest version from laurent22/joplin

## 2.4.3 (2021-09-03)

- Update to latest version from laurent22/joplin

## 2.4.2 (2021-08-31)

- Update to latest version from laurent22/joplin
- Allow custom mailer options thanks @Poudenes
- Allow connecting external db thanks @Poudenes

## 2.4.3 (2021-08-29)

- Update to latest version from laurent22/joplin

## 12.3.1 (2021-08-28)

- Update to latest version from laurent22/joplin
- Initial release
