## 4.1.5.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 4.1.5 (2026-12-19)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)
## 4.1.4.2 (2026-12-11)
- ⚠ Configuration moved from `/homeassistant/addons_config/transmission` to this app's own config folder (`/app_configs/xxx-transmission_ls`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)

## 4.1.4.1 (2026-11-17)

- The RPC password is no longer printed in the startup log, and a password containing a quote is now written correctly to settings.json

## 4.1.4 (2026-10-31)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
## 4.1.3.1 (2026-09-12)
- Add `incomplete_dir_enabled` (default `true`): set to `false` to permanently disable the incomplete-downloads directory. Restarting the add-on always overwrote Transmission's own Web UI toggle for this back to enabled (#3059); this option is read on every restart instead, so it actually sticks
- Fix a latent bug in the same code: an install where `incomplete_dir` was entirely absent from options (rather than emptied) would create and use a directory literally named `null`
 
## 4.1.3 (2026-07-04)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)
## 4.1.2 (2026-06-05)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)

## 4.1.1 (2026-02-28)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)
## 4.1.0-2 (31-01-2026)
- Minor bugs fixed

## 4.1.0 (2026-01-30)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 4.0.6-r0-ls272-4 (2025-02-21)
- Minor bugs fixed
## 4.0.6-r0-ls272-3 (2025-02-20)
- Minor bugs fixed
## 4.0.6-r0-ls272-2 (2025-01-19)
- Selected flood as default ui
- Disabled ui with issues https://github.com/alexbelgium/hassio-addons/issues/1718

## 4.0.6-r0-ls272 (2024-12-17)
- Minor bugs fixed
- Fix transmission web control
- Update to latest

## 4.0.6 (2024-06-22)
- Update to latest version from linuxserver/docker-transmission (changelog : https://github.com/linuxserver/docker-transmission/releases)
## 4.0.5-3 (2024-04-06)
- Minor bugs fixed

## 4.0.5-2 (2024-03-05)

- Minor bugs fixed

## 4.0.5 (2023-12-09)

- Update to latest version from linuxserver/docker-transmission
## 4.0.4-2 (2023-11-27)

- Minor bugs fixed
- Feat : new transmission-web-control https://github.com/alexbelgium/hassio-addons/issues/1098
- Feat : prevent caching in Ingress to allow for faster UI changes

## 4.0.4 (2023-09-02)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3 (2023-08-27)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r6-ls193 (2023-08-19)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r6-ls192 (2023-08-12)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r6-ls190 (2023-08-05)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls187 (2023-07-29)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls186 (2023-07-22)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls185 (2023-07-15)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls184 (2023-07-08)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls183 (2023-07-01)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls182 (2023-06-24)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r3-ls181 (2023-06-17)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r2-ls179 (2023-06-03)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r2-ls177 (2023-05-27)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r2-ls176 (2023-05-19)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r1-ls173 (2023-05-13)

- Update to latest version from linuxserver/docker-transmission
- Feat : cifsdomain added

## 4.0.3-r0-ls171 (2023-05-06)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r0-ls170 (2023-04-29)

- Update to latest version from linuxserver/docker-transmission

## 4.0.3-r0-ls169 (2023-04-21)

- Update to latest version from linuxserver/docker-transmission

## 4.0.2-r4-ls167 (2023-04-15)

- Update to latest version from linuxserver/docker-transmission

## 4.0.2-r4-ls166 (2023-04-08)

- Update to latest version from linuxserver/docker-transmission

## 4.0.2-r3-ls165 (2023-03-31)

- Update to latest version from linuxserver/docker-transmission

## 4.0.2-r2-ls162 (2023-03-24)

- Update to latest version from linuxserver/docker-transmission

## 4.0.2-r2-ls161 (2023-03-18)

- Update to latest version from linuxserver/docker-transmission

## 4.0.1-r0-ls159 (2023-03-11)

- Update to latest version from linuxserver/docker-transmission
- Implemented healthcheck

## 4.0.1-r0-ls158 (2023-03-04)

- Update to latest version from linuxserver/docker-transmission

## 4.0.1-r0-ls156 (2023-02-25)

- Update to latest version from linuxserver/docker-transmission

## 4.0.0-r6-ls155 (2023-02-19)

- Update to latest version from linuxserver/docker-transmission

## 4.0.0-r0-ls152 (2023-02-11)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r8-ls150 (2023-01-28)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r8-ls149 (2023-01-21)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r8-ls148 (2023-01-14)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r8-ls147 (2023-01-07)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r6-ls146 (2022-12-25)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r6-ls145 (2022-12-10)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r6-ls144 (2022-12-01)

- Update to latest version from linuxserver/docker-transmission
- WARNING : update to supervisor 2022.11 before installing

## 3.00-r6-ls143 (2022-11-19)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r6-ls142 (2022-11-14)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r6-ls141 (2022-11-11)

- Update to latest version from linuxserver/docker-transmission
- New alternative webui : transmissionic

## 3.00-r6-ls140 (2022-11-05)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls138 (2022-10-29)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls137 (2022-09-30)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls136 (2022-09-24)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls135 (2022-09-09)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls134 (2022-08-26)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls133 (2022-08-13)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls132 (2022-08-11)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls131 (2022-08-09)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls130 (2022-08-06)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls129 (2022-07-30)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls128 (2022-07-23)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls127 (2022-07-16)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls126 (2022-07-09)

- Update to latest version from linuxserver/docker-transmission
- Ingress addition

## 3.00-r5-ls125 (2022-05-21)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls124 (2022-05-12)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls123 (2022-05-05)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls122 (2022-04-28)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls121 (2022-04-16)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls120 (2022-04-14)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls119 (2022-04-09)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls118 (2022-04-02)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls117 (2022-03-24)

- Update to latest version from linuxserver/docker-transmission
- Add codenotary sign

## 3.00-r5-ls116 (2022-03-17)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls115 (2022-03-11)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls114 (2022-03-05)

- Update to latest version from linuxserver/docker-transmission
- Removed default values for disk mount

## 3.00-r5-ls113 (2022-02-24)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r5-ls112 (2022-02-22)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls109 (2022-01-27)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls108 (2022-01-20)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls107 (2022-01-04)

- Update to latest version from linuxserver/docker-transmission
- New standardized logic for Dockerfile build and packages installation
- Removal of requirement for unprotected mode
- Addition of local disks mount
- Addition of repair capabilities for the json
- Optional custom UI, with flood custom UI set by default
- Optional custom DNS setting (to avoid flooding a local DNS filter such as adguard)
- Optional whitelist
- Optional identification with USER & PASS
- Improve SMB mount code ; accepts several network disks separated by commas (//123.12.12.12/share,//123.12.12.12/hello) that are mount to /mnt/$sharename

## 3.00-r2-ls87 (2021-05-14)

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls86

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls85

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls83

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls82

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls81

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls80

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls79

- Update to latest version from linuxserver/docker-transmission

## 3.00-r2-ls78

- Update to latest version from linuxserver/docker-transmission
- Change directory from /share/transmission to /config/transmission
- Correct permissions changes
- Changed smb mounts location to /mnt/SHARE name
- Allow to mount several SMB shares using comma separated values (same password & username)

## 3.00-r2-ls77

- Update to latest version from linuxserver/docker-transmission
- Enables PUID/PGID options
