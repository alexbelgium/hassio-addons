 
## 3.1.6.5079 (2026-10-27)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Migrate legacy add-on configuration map names to current app configuration terminology.
## 3.1.0.4875.1 (2026-08-01)

- Version renamed from `3.1.0.4875-1`, which Home Assistant could not order and therefore could not reliably offer as an update: every number of the previous version is kept, as a section of its own. The addon itself and the upstream version it tracks are unchanged


## 3.1.0.4875-1 (2026-01-08)
- ⚠ MAJOR CHANGE : switch to the new config logic from homeassistant. Your configuration files will have migrated from /config/addons_config/lidarr to a folder only accessible from my Filebrowser addon called /app_configs/xxx-lidarr_nas. This avoids the addon to mess with your homeassistant configuration folder, and allows to backup the options. Migration of data should be automatic. Please be sure to update all your links however ! For more information, see here : https://developers.home-assistant.io/blog/2023/11/06/public-addon-config/

## 3.1.0.4875 (2025-11-22)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 3.0.1.4866 (2025-11-01)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.14.5.4836 (2025-10-11)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.13.3.4711 (2025-08-30)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.12.4.4658 (2025-06-13)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.11.2.4629 (2025-05-03)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.10.3.4602 (2025-03-29)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.9.6.4552 (2025-02-08)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.8.2.4493 (2024-12-21)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.7.1.4417 (2024-11-02)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.6.4.4402 (2024-10-12)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.5.3.4341 (2024-09-07)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.4.3.4248 (2024-07-20)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.3.3.4204 (2024-05-18)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.2.5.4141 (2024-04-20)
- Update to latest version from linuxserver/docker-lidarr (changelog : https://github.com/linuxserver/docker-lidarr/releases)

## 2.1.7.4030 (2024-02-17)

- Update to latest version from linuxserver/docker-lidarr
- There is now an official addon in the community repository, you should migrate to it !

## 2.0.7.3849 (2023-12-16)

- Update to latest version from linuxserver/docker-lidarr

## 1.4.5.3639 (2023-10-14)

- Update to latest version from linuxserver/docker-lidarr

## 1.3.5.3530 (2023-08-26)

- Update to latest version from linuxserver/docker-lidarr

## 1.3.5.3530-ls134 (2023-08-26)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls133 (2023-08-19)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls132 (2023-08-12)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls131 (2023-08-05)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls130 (2023-07-29)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls129 (2023-07-22)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls128 (2023-07-15)

- Update to latest version from linuxserver/docker-lidarr

## 1.2.6.3313-ls127 (2023-07-08)

- Update to latest version from linuxserver/docker-lidarr

## 1.1.4.3027-ls126 (2023-07-01)

- Update to latest version from linuxserver/docker-lidarr

## 1.1.4.3027-ls125 (2023-06-24)

- Update to latest version from linuxserver/docker-lidarr

## 1.1.4.3027-ls123 (2023-06-10)

- Update to latest version from linuxserver/docker-lidarr
## 1.1.4.3027-ls122-2 (2023-06-08)

- Minor bugs fixed

## 1.1.4.3027-ls122 (2023-06-03)

- Update to latest version from linuxserver/docker-lidarr

## 1.1.4.3027-ls121 (2023-05-27)

- Update to latest version from linuxserver/docker-lidarr

## 1.1.4.3027-ls120 (2023-05-13)

- Update to latest version from linuxserver/docker-lidarr
- Feat : cifsdomain added

## 1.1.4.3027-ls119 (2023-04-29)

- Update to latest version from linuxserver/docker-lidarr

## 1.1.4.3027-ls118 (2023-04-21)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls117-2 (2023-04-15)

- Minor bugs fixed

## 1.0.2.2592-ls117 (2023-04-15)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls116 (2023-04-08)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls114 (2023-03-31)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls113-2 (2023-03-12)

- Minor bugs fixed
- Implemented healthcheck

## 1.0.2.2592-ls113 (2023-03-11)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls112 (2023-03-04)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls111 (2023-02-19)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls109 (2023-01-28)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls108 (2023-01-22)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls107 (2023-01-21)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls106 (2022-12-25)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls104 (2022-12-03)

- Update to latest version from linuxserver/docker-lidarr
- WARNING : update to supervisor 2022.11 before installing

## 1.0.2.2592-ls103 (2022-11-14)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls102 (2022-11-08)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls101 (2022-11-02)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls100 (2022-11-01)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls99 (2022-10-18)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls98 (2022-09-27)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls97 (2022-09-20)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls96 (2022-09-09)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls95 (2022-08-30)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls94 (2022-08-16)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls93 (2022-08-09)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls92 (2022-08-04)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls91 (2022-07-26)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls90 (2022-07-12)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls89 (2022-07-05)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls88 (2022-06-23)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls87 (2022-06-16)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls86 (2022-06-14)

- Update to latest version from linuxserver/docker-lidarr

## 1.0.2.2592-ls85 (2022-06-06)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls85 (2022-05-31)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls84 (2022-05-24)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls83 (2022-05-17)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls82 (2022-05-07)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls80 (2022-05-01)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls79 (2022-04-19)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls78 (2022-04-05)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls77 (2022-03-27)

- Update to latest version from linuxserver/docker-lidarr
- Add codenotary sign

## 0.8.1.2135-ls76 (2022-03-22)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls75 (2022-03-14)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls74 (2022-03-06)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls73 (2022-02-27)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls72 (2022-02-13)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls71 (2022-02-08)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls70 (2022-02-07)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls69 (2022-01-16)

- Update to latest version from linuxserver/docker-lidarr

## 0.8.1.2135-ls68

- updated to 0.8.1.2135-ls68
- changed config location

## 0.8.1.2135-ls62-4

- Cleanup: config base folder changed to /config/addons_config (thanks @bruvv)
- New standardized logic for Dockerfile build and packages installation
- Allow mounting local drives by label. Just pust the label instead of sda1 for example
- Initial release
- SMB : accepts several disks separated by commas mounted in /mnt/$sharename
