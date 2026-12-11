 
## 4.11.0.24.1 (2026-12-11)
- ⚠ Breaking: the Home Assistant config folder (`/homeassistant`) is now mounted read-only. It is still read for `!secret` values in `secrets.yaml`. Options pointing to `/homeassistant/...` can no longer be written to: move them to `/config`, `/share` or `/media` (see the README)
- Removed the legacy migration from `/homeassistant/addons_config`, which finished long ago. Data still there is not touched; the README explains how to recover it if needed (#3346)

## 4.11.0.24 (2026-12-10)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.22 (2026-12-05)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.19 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
- Fix: the healthcheck could never report a failure, because `&>` is not a redirection in the `dash` shell that runs it
 
## 4.11.0.13 (2026-11-06)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.12 (2026-10-31)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.11 (2026-10-27)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.9 (2026-10-24)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.8 (2026-10-17)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.7 (2026-10-16)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.6 (2026-10-10)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.4 (2026-10-03)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.11.0.3 (2026-09-24)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 4.11.0.1 (2026-09-19)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.40 (2026-09-12)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 4.10.0.30 (2026-09-05)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.29 (2026-08-29)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.28 (2026-08-29)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.26 (2026-08-22)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.25 (2026-08-15)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.24 (2026-08-13)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.22 (2026-08-01)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.21 (2026-08-01)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.20 (2026-07-18)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.19 (2026-07-13)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.18 (2026-07-11)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.17 (2026-07-04)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.16 (2026-06-27)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
 
## 4.10.0.15 (2026-06-20)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## 4.10.0.14 (2026-06-05)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.10.0.13 (2026-05-30)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.10.0.11 (2026-05-02)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.10.0.10 (2026-04-18)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.10.0.8 (2026-04-04)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.10.0.6 (21-03-2026)
- Minor bugs fixed

## 4.10.0.6 (2026-03-21)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.10.0.5 (14-03-2026)
- Minor bugs fixed

## 4.10.0.5 (2026-03-14)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.10.0.4 (28-02-2026)
- Minor bugs fixed

## 4.10.0.4 (2026-02-28)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.10.0.3 (21-02-2026)
- Minor bugs fixed

## 4.10.0.3 (2026-02-21)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.10.0.1 (30-01-2026)
- Minor bugs fixed

## 4.10.0.1 (2026-01-30)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.9.4.1 (2025-12-20)
- Minor bugs fixed

## 4.9.4.1 (2025-12-20)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.9.2.8 (2025-12-13)
- Minor bugs fixed

## 4.9.2.8 (2025-12-13)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## streaming your media (beta version) 4.9.2.7 (2025-12-06)
- Minor bugs fixed

## 4.9.2.7 (2025-12-06)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 4.9.2.6 (2025-11-01)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.2.2 (2025-10-11)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.80 (2025-10-04)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.36 (2025-09-27)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.34 (2025-09-20)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.31 (2025-09-13)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.25 (2025-09-06)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.23 (2025-08-30)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.22 (2025-08-23)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.18 (2025-08-16)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.17 (2025-08-09)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.12 (2025-08-01)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.10 (2025-07-25)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.7 (2025-07-18)
- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
## 4.9.1.6 (2025-07-12)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.3 (2025-06-28)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.1 (2025-06-13)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.1.0 (2025-05-31)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.60 (2025-05-24)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.56 (2025-05-17)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.52 (2025-05-10)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.51 (2025-05-03)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.50 (2025-04-26)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)
- WARNING : migration of config to app_config instead of homeassistant config folder. Allows automatic backups. The location of the database however is not changed.

## 4.9.0.48 (2025-04-19)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.43-3 (2025-04-05)

- Minor bugs fixed

## 4.9.0.43 (2025-04-05)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.42 (2025-03-15)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.41 (2025-03-08)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.40 (2025-03-01)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.38 (2025-02-08)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.37 (2025-01-25)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.35 (2025-01-11)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.34 (2024-12-28)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.33 (2024-12-14)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.32 (2024-11-23)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.31 (2024-11-09)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.30 (2024-08-31)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.29 (2024-08-10)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.28 (2024-07-27)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.27 (2024-07-20)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.26 (2024-06-29)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.25 (2024-06-22)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.24 (2024-06-15)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.23 (2024-06-08)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.22 (2024-06-01)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.21 (2024-05-25)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.19 (2024-05-18)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.18 (2024-05-11)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.16 (2024-05-04)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.15 (2024-04-27)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.14 (2024-04-20)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.13 (2024-04-13)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.12 (2024-03-30)

- Update to latest version from linuxserver/docker-emby (changelog : https://github.com/linuxserver/docker-emby/releases)

## 4.9.0.11 (2024-03-23)

- Update to latest version from linuxserver/docker-emby

## 4.9.0.10 (2024-03-16)

- Update to latest version from linuxserver/docker-emby

## 4.9.0.8 (2024-03-02)

- Update to latest version from linuxserver/docker-emby

## 4.9.0.5-5 (2024-02-27)

- Minor bugs fixed

## 4.9.0.5-4 (2024-02-26)

- Minor bugs fixed

## 4.9.0.5-3 (2024-02-26)

- Minor bugs fixed

## 4.9.0.5-2 (2024-02-26)

- Minor bugs fixed

## 4.9.0.5 (2024-02-24)

- Update to latest version from linuxserver/docker-emby

## 4.9.0.4 (2024-02-17)

- Update to latest version from linuxserver/docker-emby

## 4.9.0.1-2 (2024-02-13)

- Minor bugs fixed

## 4.9.0.1 (2024-02-10)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.80 (2024-02-03)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.75 (2024-01-27)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.73 (2024-01-20)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.67 (2024-01-13)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.66 (2024-01-06)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.65 (2023-12-30)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.64 (2023-12-30)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.63 (2023-12-23)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.62 (2023-12-16)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.61 (2023-12-02)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.60 (2023-11-21)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.59 (2023-11-18)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.58 (2023-11-11)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.57 (2023-11-04)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.56 (2023-10-28)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.55 (2023-10-20)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.53 (2023-10-14)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.52 (2023-10-13)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.49-6 (2023-10-05)

- Minor bugs fixed

## 4.8.0.49-5 (2023-10-05)

- Minor bugs fixed

## 4.8.0.49-4 (2023-10-05)

- Minor bugs fixed

## 4.8.0.49-3 (2023-10-05)

- Minor bugs fixed

## 4.8.0.49-2 (2023-10-04)

- Minor bugs fixed
- Robust SMB & local mounts code

## 4.8.0.49 (2023-10-03)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.48 (2023-09-30)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.47 (2023-09-23)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.46 (2023-09-16)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.45-2 (2023-09-09)

- Minor bugs fixed

## 4.8.0.45 (2023-09-09)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.44 (2023-09-02)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.43 (2023-08-26)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.42 (2023-08-19)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.41 (2023-08-12)

- Update to latest version from linuxserver/docker-emby
- Arm32v7 discontinued by linuxserver, latest working version pinned

## 4.8.0.39 (2023-06-10)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.37 (2023-05-27)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.36 (2023-05-19)

- Update to latest version from linuxserver/docker-emby
- Feat : cifsdomain added

## 4.8.0.34 (2023-05-06)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.32 (2023-04-29)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.30 (2023-04-22)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.29-4 (2023-04-15)

- Minor bugs fixed
- Fix issue with smb

## 4.8.0.29 (2023-04-08)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.28 (2023-03-31)

- Update to latest version from linuxserver/docker-emby
- Implemented healthcheck

## 4.8.0.21 (2022-12-13)

- Update to latest version from linuxserver/docker-emby
- WARNING : update to supervisor 2022.11 before installing

## 4.8.0.19 (2022-11-22)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.17 (2022-11-19)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.16 (2022-11-05)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.15 (2022-10-29)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.13 (2022-10-22)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.12 (2022-10-15)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.10 (2022-09-30)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.9 (2022-09-24)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.8 (2022-08-16)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.7 (2022-07-26)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.6 (2022-07-17)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.5 (2022-07-14)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.3 (2022-06-25)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.2 (2022-06-21)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.1 (2022-06-18)

- Update to latest version from linuxserver/docker-emby

## 4.8.0.0 (2022-05-24)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.60 (2022-05-19)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.39 (2022-05-14)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.38 (2022-05-07)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.37 (2022-05-05)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.36 (2022-04-26)

- Update to latest version from linuxserver/docker-emby
- Beta: inclusion of Ingress (please report issues)

## 4.7.0.35 (2022-04-16)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.34 (2022-04-12)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.33 (2022-04-07)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.32 (2022-03-23)

- Update to latest version from linuxserver/docker-emby
- Add codenotary sign

## 4.7.0.31 (2022-03-17)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.30 (2022-03-10)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.29 (2022-03-05)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.28 (2022-03-03)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.26 (2022-02-27)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.25 (2022-02-24)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.24 (2022-02-19)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.23 (2022-02-08)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.22 (2022-01-28)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.21 (2022-01-27)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.20 (2022-01-12)

- Update to latest version from linuxserver/docker-emby
- "host_network": true to enable UPNP, chromecast, ...

## 4.7.0.19-1

- Changed local config location

## 4.7.0.19 (2021-12-14)

- Update to latest version from linuxserver/docker-emby
- New standardized logic for Dockerfile build and packages installation

## 4.7.0.18 (2021-11-20)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.17 (2021-11-08)

- Update to latest version from linuxserver/docker-emby
- Allow mounting local drives by label. Just pust the label instead of sda1 for example
- SMB : accepts several disks separated by commas mounted in /mnt/$sharename

## 4.7.0.15 (2021-10-23)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.14 (2021-10-15)

- Update to latest version from linuxserver/docker-emby
- Added watchdog feature

## 4.7.0.13 (2021-10-02)

- Update to latest version from linuxserver/docker-emby
- Allow optional silent emby output
- Allow mounting disks > sdb1
- Allow hardware acceleration

## 4.7.0.12 (2021-09-21)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.11 (2021-09-12)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.10 (2021-09-10)

- Update to latest version from linuxserver/docker-emby

## 4.7.0.9 (2021-09-04)

- Update to latest version from linuxserver/docker-emby

## 4.6.4.0 (2021-07-02)

- Update to latest version from linuxserver/docker-emby

## 4.6.3.0 (2021-06-19)

- Update to latest version from linuxserver/docker-emby

## 4.6.2.0 (2021-06-04)

- Update to latest version from linuxserver/docker-emby

## 4.6.1.0 (2021-05-25)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.51 (2021-05-23)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.50 (2021-05-20)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.48 (2021-05-19)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.47 (2021-05-18)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.46 (2021-05-15)

- Update to latest version from linuxserver/docker-emby
- Add banner to log

## 4.6.0.45 (2021-05-13)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.44 (2021-05-12)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.43 (2021-05-04)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.41 (2021-04-28)

- Update to latest version from linuxserver/docker-emby

## 4.6.0.40

- Update to latest version from linuxserver/docker-emby

## 4.6.0.39

- Update to latest version from linuxserver/docker-emby

## 4.6.0.38

- Update to latest version from linuxserver/docker-emby

## 4.6.0.37

- Update to latest version from linuxserver/docker-emby

## 4.6.0.36

- Update to latest version from linuxserver/docker-emby

## 4.6.0.35

- Update to latest version from linuxserver/docker-emby

## 4.6.0.34

- Update to latest version from linuxserver/docker-emby

## 4.6.0.33

- Update to latest version from linuxserver/docker-emby

## 4.6.0.32

- Update to latest version from linuxserver/docker-emby

## 4.6.0.31

- Update to latest version from linuxserver/docker-emby

## 4.6.0.30

- Update to latest version from linuxserver/docker-emby

## 4.6.0.29

- Update to latest version from linuxserver/docker-emby

## 4.6.0.28

- Update to latest version from linuxserver/docker-emby

## 4.6.0.26

- Update to latest version from linuxserver/docker-emby
- Enables PUID/PGID options
- New feature : mount smb share in protected mode
- New feature : mount multiple smb shares
- New config/feature : mount smbv1
- Changed path : changed smb mount path from /storage/externalcifs to /mnt/$NAS name
- Removed feature : ability to remove protection and mount local hdd, to increase the addon score
