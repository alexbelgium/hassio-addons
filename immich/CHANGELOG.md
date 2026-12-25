
## 4.0.1 (2026-12-25)
- Migrate to Immich v4 (now based on the `ghcr.io/imagegenius/immich:4` image line, tracking the v4 major release)
- BREAKING CHANGE: back up your PostgreSQL database first. Immich migrates it at the first start, and going back to v3 means restoring that backup
- BREAKING CHANGE: VectorChord 0.4 or newer is required. Update the `Postgres 15`/`Postgres latest` add-on first if yours is older
- BREAKING CHANGE: the mobile app must be version 3 or newer
- BREAKING CHANGE: security headers are now on by default and block showing Immich in a Home Assistant webpage card. Set `IMMICH_HELMET_FILE` to `false` in `env_vars` to allow it again
- A machine learning URL saved in the Immich settings keeps working after the upgrade; to change it later, use `IMMICH_CONFIG_MACHINE_LEARNING_URLS` in `env_vars`
- BREAKING CHANGE: `DISABLE_MACHINE_LEARNING: true` now also turns off a remote machine learning server enabled in the Immich settings. If you use one, set the option to `false`: the built-in server stays off while the saved URL is a remote one
- BREAKING CHANGE: if you use `IMMICH_CONFIG_FILE`, settings missing from that file now come from the ones saved in the Immich settings instead of the defaults
- BREAKING CHANGE: several API fields changed, so check your own scripts. See the README for this, HTTPS (HSTS) and reverse proxies
- Fix: the add-on now waits for a database that is still starting or being upgraded, instead of skipping its database setup, or of stopping when the database host does not answer a ping
- As of 2026-12-25, the current Immich Frame and Immich Power Tools add-ons worked with Immich v4 in our tests. Immich Frame 1.0.41.0 is the first version officially made for v4, so update that add-on once it is offered. In Immich Power Tools, people lists and photo counts may be wrong when several users share people, until its [fix](https://github.com/immich-power-tools/immich-power-tools/pull/365) is released
- Migration guide: https://immich.app/blog/v4-migration
 
## 3.4.3.2 (2026-12-22)
- Immich now also listens on IPv6 when the add-on network has it. To go back to IPv4 only, set `SERVER_HOST` to `0.0.0.0` in `env_vars` (#3377)

## 3.4.3.1 (2026-12-22)
- Preparation for Immich v4, which changes your database and needs a backup first: auto-update is now paused for this add-on, so version 4 is not installed without you. It works again once you have updated to version 4 yourself

## 3.4.3 (2026-12-19)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.4.2.2 (2026-11-27)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Redis now logs to the add-on log instead of an internal file, so Redis crashes and restarts are visible (#3297)
- Fix: the healthcheck could never report a failure, because `&>` is not a redirection in the `dash` shell that runs it

## 3.4.2 (2026-11-22)
- Update to latest version from ghcr.io/imagegenius/immich:3
## 3.4.1.1 (2026-11-17)

- Security: warn in the startup log and README while `DB_PASSWORD` is still the shipped default. No default changed.

 
## 3.4.1 (2026-11-14)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.4.0.1 (2026-11-13)
- Add optional `encoded_video_location` option to store transcoded videos outside `data_location`, like `library_location` (#3238)

## 3.4.0 (2026-11-10)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.3.6 (2026-11-06)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.3.5.3 (2026-10-28)
- Rebuild: the 3.3.5.2 amd64 image shipped a pre-0.18 bashio, which made every startup script fall back to the standalone shim (`bashio::config.false: command not found`, `MACHINE_LEARNING_CACHE_FOLDER: unbound variable`) (#3165)

## 3.3.5.2 (2026-10-28)
- Mask JWT_SECRET, cifspassword, env_vars and other secret options in the startup log (#3165)

## 3.3.5.1 (2026-10-27)
- Update to latest version from ghcr.io/imagegenius/immich:3
- Upstream tag : 3.3.5
 
## 3.3.5 (2026-10-24)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.3.3 (2026-10-17)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.3.1.1 (2026-10-16)
- Update to latest version from ghcr.io/imagegenius/immich:3
- Upstream tag : 3.3.1
 
## 3.3.1 (2026-10-10)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.2.4 (2026-10-03)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.2.2.2 (2026-09-26)
- Update to latest version from ghcr.io/imagegenius/immich:3
- Upstream tag : 3.2.2
 
## 3.2.2.1 (2026-09-24)
- Update to latest version from ghcr.io/imagegenius/immich:3
- Upstream tag : 3.2.2
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 3.2.2 (2026-09-19)
- Update to latest version from ghcr.io/imagegenius/immich:3
 
## 3.2.0.2 (2026-09-12)
- Update to latest version from ghcr.io/imagegenius/immich:3
- Upstream tag : 3.2.0

## 3.2.0.1 (2026-09-12)
- Track the version inside `ghcr.io/imagegenius/immich:3` instead of the releases of `immich-app/immich`
- The add-on is now rebuilt whenever imagegenius repoints `:3`, whether the immich version changed or the image was simply republished
- The add-on has never built immich itself, it builds on top of the imagegenius rebuild, which lags immich upstream by days to weeks. Version `3.2.0` was published while the image still contained immich `3.1.0` (issue #3060), and nothing would have rebuilt the add-on once the image caught up
- This build still contains immich **3.1.0**, and will be updated automatically once imagegenius publishes a newer image. Home Assistant cannot offer a version lower than the one installed, so the add-on number stays in the `3.2.0.x` range until the image moves past 3.2.0
 
## 3.2.0 (2026-09-12)
- Update to latest version from immich-app/immich (changelog : https://github.com/immich-app/immich/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 3.1.0.1 (2026-08-17)
- Fix `password authentication failed for user` when `DB_PASSWORD` contains special characters. Passwords are now URI-encoded before being used in the psql connection string, and SQL-escaped before being used in `CREATE`/`ALTER USER` statements
 
## 3.1.0 (2026-08-01)
- Update to latest version from immich-app/immich (changelog : https://github.com/immich-app/immich/releases)
 
## 3.0.3 (2026-07-22)
- Update to latest version from immich-app/immich (changelog : https://github.com/immich-app/immich/releases)
## 3.0.1-2 (04-07-2026)
- Minor bugs fixed
## 3.0.1 (2026-07-04)
- Migrate to Immich v3 (now based on the `ghcr.io/imagegenius/immich:3` image line, tracking the v3 major release)
- Immich v3 requires the VectorChord (`vchord`) Postgres extension; upstream `pgvecto.rs` support has been removed. Use this repository's `Postgres 15`/`Postgres 17` add-ons (or another VectorChord-capable Postgres), and let Immich finish migrating existing data before the old extension is removed
- Immich v3 requires an x86-64-v2 (or newer) CPU on amd64
- Migration guide: https://immich.app/blog/v3-migration

## 2.7.5-2 (21-05-2026)
- Minor bugs fixed

## 2.7.5 (2026-05-19)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2026.0.0 (2026-05-19)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.7.5 (2026-05-17)
- Switch upstream image tags from arch-specific (`arm64v8-latest`/`amd64-latest`) to `:latest`

## 2.7.5 (2026-04-18)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.7.4 (2026-04-11)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.6.3 (2026-04-04)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.6.2 (2026-03-28)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.6.1 (2026-03-21)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.5.6-2 (2026-02-14)
- Add `VIPS_NOVECTOR` add-on option to set `VIPS_NOVECTOR=1` for thumbnail generation workaround on aarch64 (issue #2460)

## 2.5.6 (2026-02-14)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.5.5 (2026-02-07)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.5.3 (2026-02-04)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.5.2-3 (2026-02-02)
- Minor bugs fixed

## 2.5.2-2 (2026-02-01)
- Ensure docker mods (Redis) run by keeping the container in root mode.

## 2.5.2 (2026-01-31)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.4.1 (2025-12-23)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)
## 2.3.1-3 (2025-11-23)
- Minor bugs fixed
## 2.3.1-2 (2025-11-22)
- Minor bugs fixed

## 2.3.1 (2025-11-22)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.2.3 (2025-11-08)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "2.2.1-2" (2025-11-02)
- Minor bugs fixed
## 2.2.1-2 (2025-11-02)
- 2.2.0 and 2.2.1 did not actually update immich correctly and still used 2.1.0. Fixed now

## 2.2.1 (2025-11-01)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.2.0 (2025-11-01)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.1.0 (2025-10-18)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 2.0.1 (2025-10-04)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.143.1 (2025-09-27)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)
## 1.143.0 (2025-09-22)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.142.1-2 (2025-09-17)
- Minor bugs fixed

## 1.142.1 (2025-09-16)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.142.0-2 (2025-09-13)
- Minor bugs fixed

## 1.142.0 (2025-09-12)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.141.1-2 (2025-09-09)
- Minor bugs fixed

## 1.141.1 (2025-09-09)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.140.1 (2025-08-31)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.140.0 (2025-08-30)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.139.4 (2025-08-27)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.139.3 (2025-08-25)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.139.2 (2025-08-24)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.138.1 (2025-08-19)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.138.0-1 (2025-08-19)
- New option : skip_permissions_check to skip permissions check

## 1.138.0 (2025-08-16)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.137.3 (2025-08-01)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.137.1 (2025-08-01)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.136.0 (2025-07-25)
- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)
## 1.135.3 (2025-06-21)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.134.0-2 (2025-05-31)

- Minor bugs fixed

## 1.134.0 (2025-05-31)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)
- MAJOR CHANGE : please backup your database before updating
- Added VectorChord support https://github.com/immich-app/immich/releases/tag/v1.133.0

## 1.133.1 (2025-05-24)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.132.3 (2025-05-03)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.132.1-2 (2025-04-27)

- Minor bugs fixed

## 1.132.1 (2025-04-26)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.131.3-2 (2025-04-05)

- Minor bugs fixed

## 1.131.3 (2025-04-05)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.130.3 (2025-03-29)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.129.0 (2025-03-08)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.128.0 (2025-03-01)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.126.1-14 (2025-02-20)

- Minor bugs fixed

## 1.126.1-7 (2025-02-16)

- RISK OF BREAKING CHANGE : backup both immich & postgres before starting
- RISK OF BREAKING CHANGE : rewrite and improve database creation tool using addon options (overwritting manual database creation)
- SECURITY FIX : avoid hardcoding the postgres root password and change it if was already applied
- NEW FUNCTION : allow to define a library path outside of the data location. For example, if you specify /mnt/NAS/MyPictures as "library_location", and /mnt/NAS/Immich as "data_location", it will then create the whole structure in /mnt/NAS/Immich including the /mnt/NAS/Immich/library. However, this will just be a symlink to /mnt/NAS/MyPictures ; allowing people to still manage their hard drives in a more linear manner
- Ensure host is reachable before starting
- Autocorrect homeassistant.local to local ip
- Align configuration with /app_configs
- Add gpu access

## 1.126.1 (2025-02-15)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.125.7 (2025-02-01)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.125.2 (2025-01-25)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.124.2-2 (2025-01-11)

- Minor bugs fixed

## 1.124.2 (2025-01-11)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.123.0 (2024-12-21)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.122.3 (2024-12-14)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.122.1-4 (2024-12-10)

- Fix compatibility with postgres 15 addon

## 1.122.1-3 (2024-12-08)

- Fix healthcheck (thanks @red-avtovo)

## 1.122.1-2 (2024-12-08)

- Minor bugs fixed

## 1.122.1 (2024-12-07)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.121.0 (2024-11-23)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.120.2 (2024-11-16)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.120.1 (2024-11-09)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.119.1 (2024-11-02)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.118.2 (2024-10-19)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.117.0 (2024-10-05)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.116.2 (2024-09-28)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.115.0 (2024-09-14)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.114.0 (2024-09-07)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.113.0 (2024-08-31)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.112.1 (2024-08-17)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.111.0 (2024-08-03)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.110.0 (2024-07-27)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.109.2 (2024-07-20)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.108.0 (2024-07-13)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.107.2 (2024-07-06)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.106.4-3 (2024-06-24)

- Minor bugs fixed

## 1.106.4-2 (2024-06-15)

- Minor bugs fixed

## 1.106.4 (2024-06-15)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.105.1 (2024-05-18)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.103.1 (2024-05-04)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.102.3 (2024-04-27)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.101.0 (2024-04-06)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.100.0 (2024-03-30)

- Update to latest version from imagegenius/docker-immich (changelog : https://github.com/imagegenius/docker-immich/releases)

## 1.99.0 (2024-03-23)

- Update to latest version from imagegenius/docker-immich

## 1.98.2 (2024-03-16)

- Update to latest version from imagegenius/docker-immich

## 1.98.1 (2024-03-09)

- Minor bugs fixed

## 1.98.0 (2024-03-09)

- Update to latest version from imagegenius/docker-immich

## 1.97.0 (2024-03-02)

- Update to latest version from imagegenius/docker-immich

## 1.95.1 (2024-02-24)

- Update to latest version from imagegenius/docker-immich

## 1.94.1 (2024-02-03)

- Update to latest version from imagegenius/docker-immich
- &#9888; PLEASE BACKUP before updating! Non reversible changes
- &#9888; BREAKING change : dependency on the update postgres image for vector.rs support, it will not work if you do not update postgres !
- &#9888; Database location changed from /data to /app_configs/xxx-postgres : no expected user impact other that all configuration files will also be located in this folder accessible with addons such as Filebrowser

## 1.90.2 (2023-12-09)

- Update to latest version from imagegenius/docker-immich

## 1.89.0 (2023-12-02)

- Update to latest version from imagegenius/docker-immich

## 1.88.2-3 (2023-11-27)

- Minor bugs fixed
- Fix : add REVERSE_GEOCODING_DUMP_DIRECTORY in config environment

## 1.88.2 (2023-11-25)

- Update to latest version from imagegenius/docker-immich

## 1.88.1-7 (2023-11-24)

- Minor bugs fixed

## 1.88.1-6 (2023-11-23)

- Minor bugs fixed

## 1.88.1-5 (2023-11-23)

- Minor bugs fixed
- Fixed REDIS error

## 1.88.1 (2023-11-21)

- Update to latest version from imagegenius/docker-immich

## 1.87.0 (2023-11-19)

- Update to latest version from imagegenius/docker-immich

## 1.86.0 (2023-11-18)

- Update to latest version from imagegenius/docker-immich

## 1.85.0 (2023-11-11)

- Update to latest version from imagegenius/docker-immich

## 1.84.0 (2023-11-04)

- Update to latest version from imagegenius/docker-immich

## 1.82.1 (2023-10-20)

- Update to latest version from imagegenius/docker-immich

## 1.81.1 (2023-10-07)

- Update to latest version from imagegenius/docker-immich

## 1.79.1-2 (2023-09-24)

- Minor bugs fixed
- Feat : new optional settings for ML workers and timeout https://github.com/alexbelgium/hassio-addons/issues/996

## 1.79.1 (2023-09-23)

- Update to latest version from imagegenius/docker-immich

## 1.78.1-6 (2023-09-22)

- Minor bugs fixed

## 1.78.1-5 (2023-09-21)

- Minor bugs fixed
- YOU WILL LOSE DATA : the upstream container has removed the embedded postgres (read more https://github.com/imagegenius/docker-immich/issues/90). You now need to install and configure the postgress add-on from this same repo, and reference it in the addon options. This means you will lose your current database, and will need to recreate it from scratch. Your previous database will still be exported to the file /config/addons_config/immich/old_database.gzip. However exporting it to the postgres container is quite complex and not supported.
- BREAKING CHANGE : referencing the postgres options is now required. You can either install the postgres add-on from my repo, or this one for example : https://github.com/Expaso/hassos-addons/tree/master/timescaledb
- Switch from jammy branch to latest due to deprecation

## 1.78.1 (2023-09-16)

- Update to latest version from imagegenius/docker-immich

## 1.77.0 (2023-09-09)

- Update to latest version from imagegenius/docker-immich

## 1.75.2 (2023-08-27)

- Update to latest version from imagegenius/docker-immich

## 1.75.0 (2023-08-26)

- Update to latest version from imagegenius/docker-immich

## 1.74.0 (2023-08-26)

- Update to latest version from imagegenius/docker-immich

## 1.73.0 (2023-08-19)

- Update to latest version from imagegenius/docker-immich

## 1.72.2 (2023-08-12)

- Update to latest version from imagegenius/docker-immich

## 1.71.0 (2023-08-05)

- Update to latest version from imagegenius/docker-immich

## 1.70.0 (2023-07-29)

- Update to latest version from imagegenius/docker-immich

## 1.68.0 (2023-07-22)

- Update to latest version from imagegenius/docker-immich

## 1.67.2 (2023-07-15)

- Update to latest version from imagegenius/docker-immich

## 1.66.1 (2023-07-08)

- Update to latest version from imagegenius/docker-immich
- Beware that using the built-in Postgres 14 will likely fail at some point. It is recommended to upgrade to an external Postgres 15 database. A solution is the specific addon I've built. See https://github.com/imagegenius/docker-immich/issues/90

## 1.57.1-jammy (2023-05-27)

- Minor bugs fixed
- Switch to jammy branch (new features could break but is required until a separate Postgres addon is made)

## 1.57.1 (2023-05-27)

- Update to latest version from imagegenius/docker-immich

## 1.56.1 (2023-05-19)

- Update to latest version from imagegenius/docker-immich

## 1.55.1 (2023-05-13)

- Update to latest version from imagegenius/docker-immich
- Feat : cifsdomain added

## 1.54.1 (2023-04-23)

- Update to latest version from imagegenius/docker-immich

## 1.54.0 (2023-04-21)

- Update to latest version from imagegenius/docker-immich

## 1.53.0-2 (2023-04-18)

- Minor bugs fixed
- Fix : add option `TYPESENSE_ENABLED` https://github.com/alexbelgium/hassio-addons/issues/802

## 1.53.0 (2023-04-08)

- Update to latest version from imagegenius/docker-immich

## 1.52.1 (2023-03-31)

- Update to latest version from imagegenius/docker-immich

## 1.51.2 (2023-03-24)

- Update to latest version from imagegenius/docker-immich
- Implemented healthcheck

## 1.50.1 (2023-03-04)

- Update to latest version from imagegenius/docker-immich

## 1.49.0 (2023-02-25)

- Update to latest version from imagegenius/docker-immich

## 1.47.3 (2023-02-19)

- Update to latest version from imagegenius/docker-immich

## 1.45.0 (2023-02-04)

- Update to latest version from immich-app/immich

## 1.43.1 (2023-01-28)

- Update to latest version from immich-app/immich

## 1.43.0 (2023-01-28)

- Update to latest version from immich-app/immich

## 1.42.0 (2023-01-21)

- Update to latest version from immich-app/immich

## 1.41.1 (2023-01-14)

- Update to latest version from immich-app/immich
- Initial version
