## 3.14.00.2 (2026-12-22)

- Fix Tdarr not starting with a custom `PUID`/`PGID` ("permission denied"). The files in `CONFIG_LOCATION` now get that owner at start
- The upstream start scripts now run to the end, so a custom user also gets access to the graphics card and `ffmpegVersion` (in `env_vars`) works

## 3.14.00.1 (2026-12-22)
- Add ingress: the web interface opens from the Home Assistant sidebar. The direct ports are unchanged
 
## 3.14.00 (2026-12-19)
- Update to latest version from haveagitgat/tdarr
 
## 3.12.00.1 (2026-12-13)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-tdarr`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 3.12.00 (2026-12-10)
- Update to latest version from haveagitgat/tdarr
 
## 3.11.00 (2026-12-05)
- Update to latest version from haveagitgat/tdarr
 
## 3.10.00 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from haveagitgat/tdarr
 
## 3.08.00 (2026-11-14)
- Update to latest version from haveagitgat/tdarr
 
## 3.07.00 (2026-11-10)
- Update to latest version from haveagitgat/tdarr
 
## 3.06.00 (2026-11-06)
- Update to latest version from haveagitgat/tdarr
 
## 3.04.00 (2026-10-27)
- Update to latest version from haveagitgat/tdarr
 
## 3.01.00 (2026-10-16)
- Update to latest version from haveagitgat/tdarr
 
## 2.95.01 (2026-10-10)
- Update to latest version from haveagitgat/tdarr
 
## 2.93.01 (2026-10-03)
- Update to latest version from haveagitgat/tdarr
 
## 2.90.01 (2026-09-24)
- Update to latest version from haveagitgat/tdarr
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 2.88.01 (2026-09-19)
- Update to latest version from haveagitgat/tdarr
 
## 2.87.01 (2026-09-12)
- Update to latest version from haveagitgat/tdarr
 
## 2.86.01 (2026-08-08)
- Update to latest version from haveagitgat/tdarr
 
## 2.85.01 (2026-07-25)
- Update to latest version from haveagitgat/tdarr
 
## 2.84.01 (2026-07-21)
- Update to latest version from haveagitgat/tdarr
 
## 2.83.01 (2026-07-13)
- Update to latest version from haveagitgat/tdarr
 
## 2.81.01 (2026-06-27)
- Update to latest version from haveagitgat/tdarr
 
## 2.80.01 (2026-06-23)
- Update to latest version from haveagitgat/tdarr
 
## 2.78.01 (2026-06-13)
- Update to latest version from haveagitgat/tdarr

## 2.77.01 (2026-05-30)
- Update to latest version from haveagitgat/tdarr

## 2.75.01 (2026-05-22)
- Update to latest version from haveagitgat/tdarr

## 2.73.01 (2026-05-16)
- Update to latest version from haveagitgat/tdarr

## 2.71.01 (2026-05-09)
- Update to latest version from haveagitgat/tdarr

## 2.70.01 (2026-04-23)
- Update to latest version from haveagitgat/tdarr

## 2.68.01 (2026-04-11)
- Update to latest version from haveagitgat/tdarr

## 2.67.01 (2026-04-04)
- Update to latest version from haveagitgat/tdarr

## 2.66.01 (2026-03-28)
- Update to latest version from haveagitgat/tdarr

## 2.64.02 (2026-03-21)
- Update to latest version from haveagitgat/tdarr

## 2.62.01 (2026-03-14)
- Update to latest version from haveagitgat/tdarr

## 2.61.01 (2026-03-07)
- Update to latest version from haveagitgat/tdarr

## 2.59.03 (2026-03-02)
- Update to latest version from haveagitgat/tdarr
## 2.58.02-2 (26-02-2026)
- Minor bugs fixed

## 2.58.02 (2025-12-24)
- Update to latest version from haveagitgat/tdarr

##  (2025-12-23)
- Update to latest version from haveagitgat/tdarr

## 2.58.02 (2025-11-22)
- Update to latest version from haveagitgat/tdarr

## 2.55.01 (2025-11-15)
- Update to latest version from haveagitgat/tdarr
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 2.49.01 (2025-10-11)
- Update to latest version from haveagitgat/tdarr

## 2.47.01 (2025-10-04)
- Update to latest version from haveagitgat/tdarr

## 2.46.01 (2025-09-06)
- Update to latest version from haveagitgat/tdarr
## 2.45.01 (2025-06-21)

- Update to latest version from haveagitgat/tdarr

## 2.43.01 (2025-06-13)

- Update to latest version from haveagitgat/tdarr

## 2.42.01 (2025-06-07)

- Update to latest version from haveagitgat/tdarr

## 2.41.02 (2025-05-31)

- Update to latest version from haveagitgat/tdarr

## 2.40.01 (2025-04-19)

- Update to latest version from haveagitgat/tdarr

## 2.37.01 (2025-03-29)

- Update to latest version from haveagitgat/tdarr

## 2.35.02 (2025-03-01)

- Update to latest version from haveagitgat/tdarr

## 2.32.01 (2025-02-15)

- Update to latest version from haveagitgat/tdarr

## 2.31.02 (2025-02-08)

- Update to latest version from haveagitgat/tdarr

## 2.30.01 (2025-02-01)

- Update to latest version from haveagitgat/tdarr

## 2.28.01 (2025-01-25)

- Update to latest version from haveagitgat/tdarr

## 2.27.02 (2024-10-23)

- Minor bugs fixed

## pro_1.3004 (2023-06-10)

- Update to latest version from haveagitgat/tdarr

## 2.00.20.1-2 (2023-04-23)

- Minor bugs fixed

## 2.00.20.1 (2023-04-08)

- Update to latest version from haveagitgat/tdarr
- Implement healthcheck

## 2.00.19.1 (2023-02-19)

- Update to latest version from haveagitgat/tdarr
- WARNING : update to supervisor 2022.11 before installing

## 2.00.18.2 (2022-05-21)

- Update to latest version from haveagitgat/tdarr

## 2.00.18.1 (2022-04-30)

- Update to latest version from haveagitgat/tdarr

## 2.00.18 (2022-04-19)

- Update to latest version from haveagitgat/tdarr

## 2.00.17 (2022-04-19)

- Update to latest version from haveagitgat/tdarr
- Server data (including plugins downloaded) made persistent

## 2.00.16.3 (2022-03-24)

- Update to latest version from haveagitgat/tdarr
- Initial build
