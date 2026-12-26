 
## 0.71.5 (2026-12-26)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## 0.71.4.2 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 0.71.4.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 0.71.4 (2026-12-19)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.71.2.2 (2026-12-12)
- Fix startup when PUID and PGID are set to non-root IDs (#3363)

## 0.71.2.1 (2026-12-12)
- ⚠ Configuration moved from `/homeassistant/addons_config/changedetection.io` to this app's own config folder (`/app_configs/xxx-changedetection.io`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)
- Build `FROM` the multi-arch `lscr.io/linuxserver/changedetection.io:latest` image in the Dockerfile and drop `build.json`, whose image name failed the add-on linter

## 0.71.2 (2026-12-12)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.71.1 (2026-12-10)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.70.2 (2026-11-06)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.10 (2026-10-27)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.9 (2026-10-16)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.8 (2026-10-03)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.7 (2026-09-26)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.6 (2026-09-19)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.4 (2026-09-12)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.60.3 (2026-09-05)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
 
## 0.55.8 (2026-07-16)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.55.7 (2026-05-30)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.55.5 (2026-05-19)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.55.3 (2026-05-02)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.10 (2026-04-23)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.9 (2026-04-18)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.8 (2026-04-06)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.7 (2026-03-28)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.6 (2026-03-21)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.5 (2026-03-14)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.4 (2026-03-07)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.3 (2026-03-02)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.54.2 (2026-02-28)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.53.7 (2026-02-23)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.53.5 (2026-02-21)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## 0.52.9-2 (01-02-2026)
- Minor bugs fixed

## 0.52.9 (2026-01-24)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.52.8 (2026-01-21)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.52.6 (2026-01-16)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## 0.52.4-3 (15-01-2026)
- Minor bugs fixed
## 0.52.4-2 (15-01-2026)
- Minor bugs fixed

## 0.52.4 (2026-01-14)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.52.2-1 (2026-01-13)
- Add ingress support

## 0.52.2 (2026-01-13)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## 0.51.4-2 (2026-01-09)
- Minor bugs fixed

## 0.51.4 (2025-11-29)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.51.3 (2025-11-22)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.51.1 (2025-11-15)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.40 (2025-11-08)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "0.50.38" (2025-11-01)
- Minor bugs fixed

## 0.50.38 (2025-11-01)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## "0.50.30" (2025-10-25)
- Minor bugs fixed

## 0.50.30 (2025-10-25)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## "0.50.26" (2025-10-18)
- Minor bugs fixed

## 0.50.26 (2025-10-18)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.21 (2025-10-11)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.14 (2025-09-20)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.12 (2025-09-13)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.11 (2025-08-30)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.10 (2025-08-23)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.8 (2025-08-01)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.7 (2025-07-18)
- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)
## 0.50.5 (2025-07-05)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.4 (2025-06-28)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.3 (2025-06-13)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.50.2 (2025-06-07)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.18-2 (2025-05-31)

- Minor bugs fixed

## 0.49.18 (2025-05-31)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.17 (2025-05-17)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.16 (2025-05-10)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.15 (2025-04-19)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.13 (2025-04-12)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.11 (2025-04-05)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.9 (2025-03-29)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.4 (2025-03-15)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.3 (2025-03-01)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.2 (2025-02-21)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.1 (2025-02-15)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.49.0 (2025-01-25)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.48.6 (2025-01-11)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.48.5 (2024-12-28)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.48.4 (2024-12-21)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.48.1 (2024-12-07)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.47.6 (2024-11-09)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.47.5 (2024-11-02)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.47.3 (2024-10-12)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.46.4 (2024-09-07)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.46.3 (2024-08-24)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.46.2 (2024-08-03)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.46.1-2 (2024-07-23)

- Minor bugs fixed

## 0.46.1 (2024-07-20)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.26 (2024-07-13)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.25-2 (2024-07-08)

- Minor bugs fixed

## 0.45.25 (2024-07-06)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.24 (2024-06-22)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.23 (2024-05-25)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.22-2 (2024-05-21)

- Minor bugs fixed

## 0.45.22 (2024-05-04)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.21 (2024-04-27)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.20 (2024-04-20)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.17 (2024-04-06)

- Update to latest version from linuxserver/docker-changedetection.io (changelog : https://github.com/linuxserver/docker-changedetection.io/releases)

## 0.45.16 (2024-03-09)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.14 (2024-02-10)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.13 (2024-01-20)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.12 (2024-01-06)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.9 (2023-12-23)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.8.1 (2023-12-02)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.7.3-2 (2023-11-21)

- Minor bugs fixed

## 0.45.7.3 (2023-11-18)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.7 (2023-11-11)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.5 (2023-11-04)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.3-2 (2023-11-01)

- Minor bugs fixed

## 0.45.3 (2023-10-07)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.2 (2023-09-23)

- Update to latest version from linuxserver/docker-changedetection.io

## 0.45.1 (2023-09-10)

- Initial build
