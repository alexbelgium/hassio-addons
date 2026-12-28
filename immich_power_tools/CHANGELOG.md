## 0.26.0.5 (2026-12-28)

- Pass the add-on options to the app unchanged: a `$`, `"`, `\` or backtick in `DB_PASSWORD` or another option reached it with a backslash in front, so the database login failed (#3466)
- Apply the automatic correction of `DB_HOST`, `IMMICH_URL` and `EXTERNAL_IMMICH_URL`, which the app did not receive. The `DB_HOST` warning now only shows when there is a prefix to remove

## 0.26.0.4 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 0.26.0.3 (2026-12-21)
- Fix ingress thumbnails, previews and video URLs in Find/Surprise me results without rewriting unrelated API data.
- Handle additional JavaScript URL quoting and root-relative CSS assets in ingress, including map resources.

## 0.26.0.2 (21-12-2026)
- AI_API_KEY instead of gemini

## 0.26.0.1 (2026-12-21)
- Add Ingress: the web UI can now be opened from the Home Assistant sidebar. The direct port (8001) is unchanged

## 0.26.0 (2026-11-21)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from immich-power-tools/immich-power-tools (changelog : https://github.com/immich-power-tools/immich-power-tools/releases)
## 0.25.0.1 (2026-10-10)
- Pull the upstream image from its new registry (ghcr.io/immich-power-tools/immich-power-tools) and track releases from the new immich-power-tools/immich-power-tools repository; the old varun-raj image stopped updating in February 2026, so the add-on shipped an outdated app (#3105)

## 0.25.0 (2026-10-10)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 0.24.0 (2026-09-19)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 0.23.0 (2026-09-05)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)
 
## 0.22.0 (2026-07-04)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.21.4 (2026-05-22)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.21.3 (2026-05-02)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.21.2 (2026-04-23)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.21.1 (2026-04-11)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.20.1 (2026-03-28)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.20.0 (2026-03-07)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.19.1 (2026-02-07)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "0.19.0" (2025-11-01)
- Minor bugs fixed

## 0.19.0 (2025-11-01)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.18.0 (2025-08-30)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.17.0 (2025-08-01)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.16.0 (2025-05-24)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)

## 0.15.0 (2025-03-29)
- Update to latest version from varun-raj/immich-power-tools (changelog : https://github.com/varun-raj/immich-power-tools/releases)
## 0.14.0-5 (2025-03-03)
- Minor bugs fixed
## 0.14.0-4 (2025-02-19)
- Minor bugs fixed
## 0.14.0-3 (2025-02-17)
- Minor bugs fixed
## 0.14.0 (2025-02-17)
- First build
