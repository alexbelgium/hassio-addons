 
## 3.6.0 (2027-01-02)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 3.5.2 (2026-12-26)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 3.4.1 (2026-12-19)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 3.4.0 (2026-12-12)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 3.3.0 (2026-12-05)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 3.1.0 (2026-11-28)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 3.0.1.1 (2026-11-23)

- Fix startup failure (`Aurral's database is in /app/backend/data, but Aurral 3 only reads /config`): set `AURRAL_DATA_DIR=/config/data`, where the add-on keeps its data. Existing data stays where it is
- Set `LIBRARY_FOLDER` instead of `DOWNLOAD_FOLDER`, which Aurral 3 has deprecated
- Start through `tini` with upstream's node flags, as the upstream image does
- Remove the `weekly_flow_folder` option, which has had no effect since 2.10.0.1, and the unused `/app/backend/data` and `/app/downloads` symlinks
- Keep using the database in `/config` for installs that first started on 3.0.1
- Show `/media` and `/share` in **Browse folders** instead of the add-on's private `/data`
- README: notes on upgrading to 3.0. The descriptions no longer say Aurral is for Lidarr
- AppArmor: allow writes to `/config` and `/media`, where the data and download folders live

## 3.0.1 (2026-11-21)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.13.0 (2026-11-06)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.12.0.1 (2026-10-29)

- Fix startup failure (`Cannot find module '/app/backend/server.js'`): start `backend/server.ts`, the entry point upstream now uses (#3176)

## 2.12.0 (2026-10-27)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.11.0 (2026-10-24)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
## 2.10.0.1 (03-10-2026)
- Apply the `download_folder` option; it was ignored and downloads always went to `/share/aurral/downloads/weekly-flow`
- Stop setting `WEEKLY_FLOW_FOLDER`, which Aurral reads as a deprecated alias that overrides `DOWNLOAD_FOLDER`. Flows go to a subfolder of the download folder; `weekly_flow_folder` has no effect
- `download_folder` can also point into `/media`

 
## 2.10.0 (2026-09-24)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.9.1 (2026-09-19)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 2.8.0 (2026-09-05)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.7.0 (2026-08-29)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.5.1 (2026-08-22)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.4.0 (2026-08-13)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.1.0 (2026-08-08)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.0.3 (2026-08-01)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.0.2 (2026-08-01)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 2.0.0 (2026-07-22)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 1.76.52 (2026-07-11)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
 
## 1.76.51 (2026-06-17)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
## 1.76.49 (2026-06-05)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
## 1.76.42 (2026-06-01)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)

## 1.76.40 (2026-05-30)
- Update to latest version from lklynet/aurral (changelog : https://github.com/lklynet/aurral/releases)
## 1.76.17-2 (21-05-2026)
- Minor bugs fixed
## 1.76.17-1 (21-05-2026)
- Minor bugs fixed
# Changelog

## 1.76.17-2

- Fix entrypoint: use HA-injected env vars instead of bashio (not available in upstream image)
- Restore mkdir for persistent data/download directories

## 1.76.17-1

- Add `weekly_flow_folder` option (configurable subfolder for weekly flow files)
- Fix addon config schema (`env_vars` -> `environment`)
- Add image tag for alexbelgium build pipeline

## 1.76.17

- Initial release
