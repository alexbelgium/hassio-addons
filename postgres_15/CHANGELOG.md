
## 15.18.1.8 (2026-12-22)

- Fixed: PostgreSQL could be shut down during successful startup when the container could not signal the server process. Wait for actual database readiness instead (#3407).

## 15.18.1.7 (2026-12-22)

- Fixed: detect an existing PostgreSQL cluster in a versioned database subdirectory, not only directly in the database folder (#3405)
- Fixed: refuse to initialize over unrecognized or ambiguous database data, stop the add-on if PostgreSQL fails to start, and stop the actual running cluster on shutdown

## 15.18.1.6 (2026-12-22)

- Fixed: databases with a logical replication slot (used by PowerSync in wger) could not have their extensions updated

## 15.18.1.5 (2026-12-19)
- Update to latest version from ghcr.io/immich-app/postgres
- Upstream tag : 15-vectorchord1.5.0-pgvector0.8.7
 
## 15.18.1.4 (2026-12-05)
- Update to latest version from ghcr.io/immich-app/postgres
- Upstream tag : 15-vectorchord1.5.0-pgvector0.8.7
 
## 15.18.1.3 (2026-11-30)

- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Reduced idle CPU use: the healthcheck no longer loads bashio at every run (#3304)

## 15.18.1.2 (2026-11-21)
- Update to latest version from ghcr.io/immich-app/postgres
- Upstream tag : 15-vectorchord1.1.1-pgvector0.8.7
## 15.18.1.1 (2026-11-17)

- Security: warn in the startup log and README while `POSTGRES_PASSWORD` is still the shipped default. No default changed.

## 15.18.1 (2026-11-17)
- Update to latest version from ghcr.io/immich-app/postgres
- Upstream tag : 15-vectorchord1.1.1-pgvector0.8.5

## 15.18.0 (2026-11-14)

- The add-on now updates itself: it follows the upstream image, so PostgreSQL minor releases (now 15.18) and VectorChord / pgvector releases (now 1.1.1 / 0.8.5) arrive as add-on updates
- BREAKING CHANGE: VectorChord 1.1.1 requires Immich 2.5.0 or newer. Update Immich first if yours is older
- BREAKING CHANGE: pgvecto.rs (`vectors`) is no longer shipped, upstream stopped building it. It is dropped from databases where nothing uses it; a database that still stores data in its types keeps running but cannot read those columns
- Fixed: the Immich add-ons were never actually restarted after an extension update, the list of add-ons was read from the wrong place
- PostgreSQL settings can be set in `postgresql.override.conf` in the add-on config folder, see the README
- The build of the add-on now checks its PostgreSQL and VectorChord versions against the range declared by the Immich version of this repository, and fails rather than publish an image Immich would refuse
- Extensions are now updated before PostgreSQL accepts connections, with the VectorChord indexes rebuilt in the same transaction, so an interrupted update can no longer leave an index unusable. The add-on no longer restarts itself after an extension update
- Migrate legacy add-on configuration map names to current app configuration terminology.

## 15.7.47 (2026-08-01)

- Version renamed from `15.7-47`, which Home Assistant could not order and therefore could not reliably offer as an update: every number of the previous version is kept, as a section of its own. The addon itself and the upstream version it tracks are unchanged

- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 15.7-47 (2025-06-24)

- Fix healthcheck to run with correct user and database

## 15.7-46 (2025-06-23)

- Version 45 was erroneous : you need to restore prior to version 45 then update to 46 again. If you don't have a backup please create an issue in the github repo

## 15.7-45 (2025-06-23)

- Minor bugs fixed

## 15.7-44 (2025-05-30)

- Minor bugs fixed

## 15.7-43 (2025-05-30)

- Minor bugs fixed

## 15.7-41 (2025-05-30)

- BREAKING CHANGE : please backup your database before updating
- Automatically restarts immich addons after upgrade
- Describe list of databases and extensions in log
- Improve upgrade system for postgres and extensions
- Drop vectors from postgres database (not needed)
- Switch to new image supporting both vector.rs and VectorChord to support immich https://github.com/immich-app/immich/releases/tag/v1.133.0

## 15.7-29 (2025-02-15)

- Minor bugs fixed

## 15.7-28 (2025-02-15)

- Minor bugs fixed

## 15.7-27 (2025-02-15)

- Major update, please backup first
- Automatic handling of upgrades
- Restore clean shutdown

## 15.7-16 (2025-01-22)

- Minor bugs fixed

## 15.7-14 (2025-01-15)

- Minor bugs fixed

## 15.7-13 (2025-01-15)

- Redirect logs to addons log
- Removed vector.rs installation script, it is now part of the upstream entrypoint

## 15.7-7 (2025-01-03)

- Fix vector.rs not found at startup

## 15.7-4 (2024-12-05)

- Fix env error
- Fix database shutdown
- Upgrade postgres to 15.7
- Update pgvector to v0.3.0

## 15.5-7 (2024-02-24)

- Update pgvector to 0.2.0

## 15.5-6 (2024-02-03)

- Fix : use custom postgres username

## 15.5-5 (2024-02-03)

- Revert vector to 0.1.11 as only version supported by immich

## 15.5-4 (2024-01-31)

- &#9888; PLEASE BACKUP before updating! Non reversible changes
- &#9888; WARNING : addition of pgvecto.rs extension, potentially breaking change ! Be sure to backup prior to update
- &#9888; Database location changed from /data to /app_configs/xxx-postgres : no expected user impact other that all configuration files will also be located in this folder accessible with addons such as Filebrowser

## 15.5 (2023-11-11)

- Update to latest version from postgres

## 15.4 (2023-09-09)

- Update to latest version from postgres

## 15.3-11 (2023-09-08)

- Minor bugs fixed

## 15.3-10 (2023-09-08)

- Minor bugs fixed

## 15.3-9 (2023-09-08)

- Minor bugs fixed

## 15.3-7 (2023-09-07)

- Minor bugs fixed

## 15.3-6 (2023-09-07)

- Minor bugs fixed

## 15.3-5 (2023-09-07)

- Minor bugs fixed

## 15.3-2 (2023-09-07)

- Minor bugs fixed
- Ensure postgres.conf persistcene

## 15.3

- Initial release
- Removed useless webui button
