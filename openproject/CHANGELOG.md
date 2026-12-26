 
## 18.0.3 (2026-12-26)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
## 18.0.2.4 (2026-12-25)

- Add read-only access to the Home Assistant SSL directory
  to allow custom HTTPS configurations using existing
  SSL certificates.

## 18.0.2.3 (2026-12-23)

- WARNING: make a backup before this update. The database is upgraded at the first start and can't go back to the previous version
- Fix: the add-on showed 18.0.2 but still contained OpenProject 17.9.12. It now really contains 18.0.2, and the next updates also change the app
- Fix: with a database from the first versions of the add-on (PostgreSQL 13), OpenProject 17.9 stopped with `syntax error at or near "NULLS"`. The database is converted to PostgreSQL 18 at the first start, and the old one is kept in `/data/pg-old`. This needs free space for a second copy of the database

## 18.0.2.2 (2026-12-22)

- Fix: OpenProject refused to start with `INSECURE SECRET_KEY_BASE DETECTED`, even when the `OPENPROJECT_SECRET_KEY_BASE` option was set. The option is now used, and without a private value the add-on creates a random key and keeps it. Every user has to log in again once

## 18.0.2.1 (2026-12-22)
- The add-on is now stopped during its Home Assistant backup (`backup: cold`), so the files of its PostgreSQL database are consistent

## 18.0.2 (2026-12-10)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 18.0.1 (2026-12-05)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.9.8 (2026-11-21)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
## 17.9.7.1 (2026-11-17)

- Security: warn in the startup log and README while `OPENPROJECT_SECRET_KEY_BASE` is still the shipped default. No default changed.

 
## 17.9.7 (2026-11-10)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.9.6 (2026-10-31)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.9.4 (2026-10-27)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.9.3 (2026-10-24)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.9.2 (2026-10-16)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.9.1 (2026-10-03)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 17.8.0 (2026-09-05)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.7.2 (2026-08-13)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.7.1 (2026-08-08)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.6.0 (2026-07-18)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.5.1 (2026-06-17)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
 
## 17.5.0 (2026-06-11)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.4.0 (2026-05-16)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.3.1 (2026-04-23)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.2.3 (2026-04-04)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
## 17.2.2-3 (30-03-2026)
- Minor bugs fixed

## 17.2.2 (2026-03-21)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.2.0 (2026-03-14)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.1.2 (2026-02-28)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.1.1 (2026-02-21)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.1.0 (2026-02-14)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.0.3 (2026-02-07)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.0.2 (2026-01-30)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.0.1 (2026-01-16)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 17.0.0 (2026-01-14)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.6.4 (2026-01-10)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.6.3 (2025-12-13)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.6.2 (2025-12-06)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.6.1 (2025-11-15)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.6.0 (2025-11-08)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "16.5.1" (2025-10-18)
- Minor bugs fixed

## 16.5.1 (2025-10-18)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.5.0 (2025-10-11)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.4.1 (2025-09-20)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.4.0 (2025-09-13)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.3.2 (2025-08-30)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.3.1 (2025-08-16)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.2.2 (2025-08-09)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.2.0 (2025-07-18)
- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)
## 16.1.1 (2025-06-28)

- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.1.0 (2025-06-21)

- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.0.1 (2025-06-07)

- Update to latest version from opf/openproject (changelog : https://github.com/opf/openproject/releases)

## 16.0-10 (2025-06-02)

- Minor bugs fixed

## 16.0-9 (2025-06-02)

- Minor bugs fixed

## 16.0-8 (2025-06-02)

- Minor bugs fixed

## 16.0-7 (2025-06-02)

- Minor bugs fixed

## 16.0-6 (2025-06-01)

- BREAKING CHANGE : now options must be configured from the addon options : OPENPROJECT_SECRET_KEY_BASE ; OPENPROJECT_HOST**NAME ; OPENPROJECT_HTTPS ; OPENPROJECT_DEFAULT**LANGUAGE
- BREAKING CHANGE : enable config.yaml for additional environment variables
- BREAKING CHANGE : moved files to /config instead of /data to be able to see them
- Add persistence for data attachements

## 16.0-3 (2025-06-01)

- Minor bugs fixed

## 16.0 (2025-05-31)

- Minor bugs fixed

## 2024-05-25

- Update to latest version from openproject/openproject (changelog : https://github.com/openproject/openproject/releases)

## 14.1.0-2 (2024-05-22)

- Minor bugs fixed

## 14.1.0 (2024-05-22)

- Update openproject to 14.1.0

## 14.1 (2024-05-20)

- Booting issues & Persistence

## 14 (2024-05-09)

- Initial release. Welcome openproject to home assistant!
