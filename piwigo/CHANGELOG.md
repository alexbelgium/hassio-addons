 
## 17.0.0 (2027-01-02)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)
## 16.5.0.3 (2026-12-22)

- Fix: Piwigo did not start with the default options, because PHP refuses to run as root unless told to. `PUID` and `PGID` are now 1000 by default, and 0 works too

## 16.5.0.2 (2026-12-20)
- Uploaded photos (`upload` and `galleries` folders) are now kept in this app's config folder, at `/app_configs/xxx-piwigo/gallery`. Before, they were in an unmapped container volume that is lost whenever Home Assistant recreates the app container (for example on an update), and this update cannot recover photos already lost that way. Photos uploaded since the app last started are still in that old volume and are not carried over: if you need them, download them from Piwigo before updating

## 16.5.0.1 (2026-12-13)
- ⚠ Configuration moved from `/homeassistant/addons_config/piwigo` to this app's own config folder (`/app_configs/xxx-piwigo`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The saved nginx and php files that pointed to the old folder are updated to the new one
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)

## 16.5.0 (2026-11-10)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.

## 16.4.0 (2026-05-09)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 16.3.0 (2026-02-28)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 16.2.0 (2026-01-03)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 16.1.0 (2025-12-06)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 16.0.0 (2025-11-29)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release


## 15.7.0 (2025-11-08)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 15.6.0 (2025-07-25)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 15.5.0 (2025-03-15)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 15.4.0 (2025-03-01)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 15.3.0 (2024-12-21)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 15.1.0 (2024-11-16)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 15.0.0 (2024-10-26)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 14.5.0 (2024-07-20)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 14.4.0 (2024-04-20)
- Update to latest version from linuxserver/docker-piwigo (changelog : https://github.com/linuxserver/docker-piwigo/releases)

## 14.3.0 (2024-03-02)

- Update to latest version from linuxserver/docker-piwigo

## 14.2.0 (2024-02-03)

- Update to latest version from linuxserver/docker-piwigo

## 14.1.0 (2023-12-30)

- Update to latest version from linuxserver/docker-piwigo

## 14.0.0 (2023-12-16)

- Update to latest version from linuxserver/docker-piwigo

## 13.8.0 (2023-07-08)

- Update to latest version from linuxserver/docker-piwigo

## 13.7.0 (2023-05-13)

- Update to latest version from linuxserver/docker-piwigo
- Feat : cifsdomain added

## 13.6.0 (2023-02-25)

- Update to latest version from linuxserver/docker-piwigo
- Realign to upstream folders

## 13.5.0 (2023-01-28)

- Update to latest version from linuxserver/docker-piwigo

## 13.4.0 (2022-12-25)

- Update to latest version from linuxserver/docker-piwigo

## 13.3.0 (2022-11-29)

- Update to latest version from linuxserver/docker-piwigo
- WARNING : update to supervisor 2022.11 before installing

## 13.2.0 (2022-11-19)

- Update to latest version from linuxserver/docker-piwigo

## 13.1.0 (2022-10-25)

- Update to latest version from linuxserver/docker-piwigo

## 13.0.0 (2022-10-13)

- Update to latest version from linuxserver/docker-piwigo

## 12.3.0 (2022-07-02)

- Update to latest version from linuxserver/docker-piwigo
- Add codenotary sign

## 12.2.0 (2022-01-04)

- Update to latest version from linuxserver/docker-piwigo
- New standardized logic for Dockerfile build and packages installation

## 12.1.0 (2021-11-13)

- Update to latest version from linuxserver/docker-piwigo

## 12.0.0 (2021-11-05)

- Update to latest version from linuxserver/docker-piwigo
- Allow mounting local drives by label. Just pust the label instead of sda1 for example
- Allow mounting of devices up to sdg2

## 11.5.0 (2021-05-15)

- Update to latest version from linuxserver/docker-piwigo

## 11.4.0

- Update to latest version from linuxserver/docker-piwigo
