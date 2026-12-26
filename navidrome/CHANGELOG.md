 
## 0.66.0 (2026-12-26)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
## 0.65.0.1 (2026-12-22)

- Fix: with `ssl: true`, the certificate was not found unless its full path was given. A file name is now looked up in `/ssl`
- Fix: the `scan_schedule` option had no effect. If you set it, the library is now scanned at that time

## 0.65.0 (2026-12-05)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
- Exclude **/artwork/hashed/** @theodorx7

## 0.64.2 (2026-09-26)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
 
## 0.64.1 (2026-09-24)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 0.64.0 (2026-09-19)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 0.63.2 (2026-07-18)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
## 0.62.0-2 (19-06-2026)
- Minor bugs fixed
 
## 0.62.0 (2026-06-11)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.61.2 (2026-04-23)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.61.1 (2026-04-06)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.61.0 (2026-04-04)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.60.3 (2026-02-14)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.60.0 (2026-02-04)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.59.0 (2025-12-13)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
## 0.58.5-2 (2025-11-15)
- Minor bugs fixed

## 0.58.5 (2025-11-15)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
## 0.58.0-1 (2025-11-15)
- Allow mounting local disks by adding the required Linux capabilities to the add-on.
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 0.58.0 (2025-08-01)
- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)
## 0.57.0 (2025-07-05)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.56.1 (2025-05-31)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.55.2 (2025-04-12)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.55.1-2 (2025-03-29)

- Minor bugs fixed

## 0.55.1 (2025-03-22)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.55.0 (2025-03-15)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.54.5 (2025-02-21)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.54.4-2 (2025-02-15)

- Minor bugs fixed

## 0.54.4 (2025-01-18)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.54.3 (2025-01-04)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.54.2 (2024-12-28)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.53.3 (2024-09-28)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.53.1 (2024-09-21)

- Update to latest version from navidrome/navidrome (changelog : https://github.com/navidrome/navidrome/releases)

## 0.52.5-7 (2024-08-20)

- Reduced access to media to read-only as write permissions are not required https://www.navidrome.org/docs/usage/security/#permissions
- Set the web UI link to use the default port
- Make config options work by splitting default values and schemas
- Exclude the cache from backups
- Expose more Navidrome config options
- Explicitly export shell variables for Navidrome to pick up

## 0.52.5-6 (2024-08-17)

- Gave access to /media

## 0.52.5-5 (2024-08-16)

- Minor bugs fixed

## 0.52.5-4 (2024-08-14)

- Minor bugs fixed

## 0.52.5-3 (2024-07-13)

- Add rootfs to docker image

## 0.52.5-2 (2024-05-22)

- Minor bugs fixed

## 0.52.5 (2024-05-22)

- Initial release. Welcome Navidrome to home assistant!
