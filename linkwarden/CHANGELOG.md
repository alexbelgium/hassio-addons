 
## 2.18.0 (2026-12-26)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
## 2.17.0.2 (2026-12-22)

- Fix: the health check tested the wrong port, so the add-on was always shown as unhealthy, and could be restarted again and again if its watchdog was on

## 2.17.0.1 (2026-12-22)
- The add-on is now stopped during its Home Assistant backup (`backup: cold`), so the files of its PostgreSQL database are consistent

## 2.17.0 (2026-11-11)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
 
## 2.16.3.1 (19-09-2026)
- Fix startup failure (Prisma P3018/P3009, collation "und-x-icu" for encoding "SQL_ASCII" does not exist) after the 2.16.3 update (#3073): a local database created as SQL_ASCII by older versions is converted once to UTF8 at startup, the original is kept as `linkwarden_sql_ascii_backup`. New databases are created as UTF8.

## 2.16.3 (2026-09-12)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 2.16.1 (2026-08-22)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
 
## 2.16.0 (2026-08-01)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
## 2.15.1.2 (2026-07-22)
- **Potential breaking change:** Create a full Home Assistant backup before upgrading. This release changes the Linkwarden application startup and database migration invocation.
- Fix startup after Linkwarden 2.15 changed its production container layout.
- Replace the legacy Yarn-based startup with direct Prisma, web, and worker runtime commands.

## 2.15.1 (2026-07-22)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.14.1 (2026-04-23)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
## 2.14.0-2 (14-04-2026)
- Minor bugs fixed

## 2.14.0 (2026-03-28)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.13.5 (2025-12-28)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.13.4 (2025-12-27)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.13.3 (2025-12-23)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.13.2 (2025-12-13)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "2.13.1" (2025-10-18)
- Minor bugs fixed

## 2.13.1 (2025-10-18)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.13.0 (2025-09-27)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.12.2 (2025-08-30)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.11.7 (2025-08-16)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.11.5 (2025-07-25)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.11.4 (2025-07-18)
- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)
## 2.11.3 (2025-07-12)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.11.2 (2025-07-05)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.11.1 (2025-06-28)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.10.2-2 (2025-05-11)

- Minor bugs fixed

## 2.10.2 (2025-05-10)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.10.0 (2025-04-12)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.9.3-2 (2025-01-19)

- Minor bugs fixed

## 2.9.3 (2025-01-18)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.9.2 (2025-01-11)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.8.4 (2024-12-04)

- Minor bugs fixed

## 2.8.3 (2024-11-16)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.7.1 (2024-08-17)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.6.2 (2024-07-27)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.6.0-3 (2024-07-21)

- Minor bugs fixed

## 2.6.0-2 (2024-07-21)

- Minor bugs fixed

## 2.6.0 (2024-07-20)

- Update to latest version from linkwarden/linkwarden (changelog : https://github.com/linkwarden/linkwarden/releases)

## 2.5.3-2 (2024-05-08)

- Using latest tag
