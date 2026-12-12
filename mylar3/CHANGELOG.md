## 0.11.0.1 (2026-12-12)
- ⚠ `config.yaml` and the custom script moved from `/homeassistant/addons_config/mylar3` to this app's own config folder (`/app_configs/xxx-mylar3`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)

- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 0.11.0 (2026-08-22)
- Update to latest version from linuxserver/docker-mylar3 (changelog : https://github.com/linuxserver/docker-mylar3/releases)
 
## 0.10.0 (2026-06-17)
- Update to latest version from linuxserver/docker-mylar3 (changelog : https://github.com/linuxserver/docker-mylar3/releases)

## 0.9.0 (2026-04-23)
- Update to latest version from linuxserver/docker-mylar3 (changelog : https://github.com/linuxserver/docker-mylar3/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 0.8.3 (2025-08-23)
- Update to latest version from linuxserver/docker-mylar3 (changelog : https://github.com/linuxserver/docker-mylar3/releases)

## 0.8.2 (2025-03-15)
- Update to latest version from linuxserver/docker-mylar3 (changelog : https://github.com/linuxserver/docker-mylar3/releases)

## 0.8.1.1 (2025-01-18)
- Update to latest version from linuxserver/docker-mylar3 (changelog : https://github.com/linuxserver/docker-mylar3/releases)

## 0.8.0 (2024-03-16)
- Update to latest version from linuxserver/docker-mylar3

## 0.7.8 (2024-01-20)

- Update to latest version from linuxserver/docker-mylar3

## 0.7.7 (2023-12-30)

- Update to latest version from linuxserver/docker-mylar3

## 0.7.6 (2023-11-19)

- Update to latest version from linuxserver/docker-mylar3

## 0.7.5 (2023-08-26)

- Update to latest version from linuxserver/docker-mylar3

## 0.7.4 (2023-08-19)

- Update to latest version from linuxserver/docker-mylar3

## 0.7.3 (2023-07-29)

- Update to latest version from linuxserver/docker-mylar3
- Arm32v7 discontinued by linuxserver, latest working version pinned

## 0.7.2 (2023-05-13)

- Update to latest version from linuxserver/docker-mylar3
- Feat : cifsdomain added

## 0.7.1 (2023-03-24)

- Update to latest version from linuxserver/docker-mylar3
- Implemented healthcheck

## 0.7.0 (2022-12-10)

- Update to latest version from linuxserver/docker-mylar3
- WARNING : update to supervisor 2022.11 before installing

## 0.6.9 (2022-08-11)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.8 (2022-05-19)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.7 (2022-04-19)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.6 (2022-03-25)

- Update to latest version from linuxserver/docker-mylar3
- Add codenotary sign

## 0.6.5.2 (2022-03-17)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.5 (2022-03-08)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.4 (2022-02-10)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.3 (2022-01-06)

- Update to latest version from linuxserver/docker-mylar3

## 0.6.2 (2021-12-20)

- Update to latest version from linuxserver/docker-mylar3
- New standardized logic for Dockerfile build and packages installation

## 0.6.1 (2021-12-11)

- Update to latest version from linuxserver/docker-mylar3
- Initial release
