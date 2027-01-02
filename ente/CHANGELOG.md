 
## 4.4.28.14 (2027-01-02)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 2.0.1
## 4.4.28.13 (2026-12-23)

- The direct ports now also answer on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 4.4.28.12 (2026-12-22)

- Fix: photos could not be uploaded or opened from a phone or another computer, because the add-on told them to use `127.0.0.1`, their own address. The photo storage is now published on port 3200, at the host of `ENTE_ENDPOINT_URL`
- New option `S3_ENDPOINT_URL`, for a reverse proxy or another port. **If you use https, set it**: see the README
- Port 3200 is now open on your network. The storage has a random password, and the photos in it are encrypted

## 4.4.28.11 (2026-12-22)
- ⚠️ Home Assistant backups now include the internal PostgreSQL database, which was left out before: make a new backup after updating. Photos and videos (`/config/minio-data`) are still not included, copy them separately while the add-on is stopped (see the README)
- The add-on is now stopped during its backup (`backup: cold`) so the database files are consistent

## 4.4.28.10 (2026-12-19)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.3.72
 
## 4.4.28.9 (2026-12-05)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 2.0.0
 
## 4.4.28.8 (2026-11-28)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.0.13
 
## 4.4.28.7 (2026-11-21)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 4.4.27
 
## 4.4.28.6 (2026-11-14)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.3.70
 
## 4.4.28.5 (2026-11-06)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.3.69
 
## 4.4.28.4 (2026-10-27)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.7.31
 
## 4.4.28.3 (2026-10-24)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.3.66
 
## 4.4.28.2 (2026-10-16)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.7.30
## 4.4.28.1 (2026-10-10)
- Fix build: MinIO no longer serves its community binaries from dl.min.io (HTTP 410); install MinIO and its client from Alpine packages instead
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 4.4.28 (2026-09-12)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.7.29
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 4.4.27 (2026-09-05)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.7.28
 
## 4.4.26 (2026-08-13)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Upstream tag : 1.3.61
## 4.4.25 (2026-08-08)
- Update to latest version from ente/ente (changelog : https://github.com/ente/ente/releases)
- Fix build failure: upstream renamed the `ente-io` org to `ente`, so the base image is now `ghcr.io/ente/server` (GHCR does not follow the rename)

## 4.4.23 (2026-06-11)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)
## 1.7.24 (2026-06-05)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)
## 4.4.22-7 (04-06-2026)
- Minor bugs fixed
## 4.4.22-6 (04-06-2026)
- Fix SIGPIPE (exit 141) on startup: tr piped to head -c against /dev/urandom
  now suppresses the expected SIGPIPE under set -o pipefail
## 4.4.22-5 (04-06-2026)
- Fix AppArmor profile name (was copied from qbittorrent, could collide with that add-on)
- Expose Accounts (3001), Auth (3003) and Cast (3004) ports so the login/2FA web apps are reachable
- Default external Postgres port to 5432 when DB_PORT is left blank
- Write the correct DB host/port to museum.yaml when using an external database
- Exclude minio-data and postgres folders from Home Assistant backups
## 4.4.22-4 (04-06-2026)
- Minor bugs fixed
## 4.4.22-3 (04-06-2026)
- Remove DISABLE_WEB_UI option, web UI is now always enabled
- Make MinIO internal-only (127.0.0.1) since museum proxies S3 operations
- Fix web UI API origin: use ENTE_ENDPOINT_URL so browsers can reach the API
- Hardcode MinIO credentials internally (no longer user-configurable)
- Remove dead options: MINIO_DATA_LOCATION, MINIO_ROOT_USER, MINIO_ROOT_PASSWORD

## 4.4.22-2 (04-06-2026)
- Minor bugs fixed

## 4.4.23 (2026-06-03)
- Fix nginx rewrite loop on /index.html causing 500 Internal Server Error in Web UI

## 4.4.22 (2026-05-16)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.21 (2026-05-09)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.20 (2026-04-23)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.19 (2026-04-04)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.3.28 (2026-03-28)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.7.21 (2026-03-07)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.3.16 (2026-02-28)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.3.15 (2026-02-23)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.17 (2026-02-21)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.16 (2026-02-14)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.17 (2026-02-07)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.7.18 (2026-02-04)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.7.17 (2026-01-30)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)
## 4.4.15 (2026-01-03)
- Minor bugs fixed

## 4.4.13 (2025-12-20)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.12 (2025-11-29)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.10 (2025-11-22)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.11 (2025-11-15)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.10 (2025-11-08)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "4.4.6-3" (2025-11-05)
- Minor bugs fixed
## "4.4.6-2" (2025-11-04)
- Minor bugs fixed
## "4.4.6" (2025-11-01)
- Minor bugs fixed

## 4.4.6 (2025-11-01)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.5 (2025-10-11)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 1.2.9 (2025-10-04)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.4 (2025-08-09)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)

## 4.4.3 (2025-07-25)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)
## 4.4.0-2 (2025-07-20)
- Minor bugs fixed

## 4.4.0 (2025-07-18)
- Update to latest version from ente-io/ente (changelog : https://github.com/ente-io/ente/releases)
## 1.1.57-3 (2025-07-18)
- Minor bugs fixed
## 1.1.57-2 (2025-07-17)
- Minor bugs fixed
## 1.1.57 (2025-07-17)
- Minor bugs fixed

