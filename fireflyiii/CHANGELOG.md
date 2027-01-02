 
## 6.7.25 (2027-01-02)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.24 (2026-12-26)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
## 6.7.21.2 (2026-12-22)

- Fix: the `Updates` option never worked (wrong command, and no access to the database settings), so recurring transactions and automatic budgets were not processed. **They now are, from the next scheduled run on**

## 6.7.21.1 (2026-12-22)

- New installs with the built-in SQLite database start at the first try. The first start stopped with `Could not open input file: artisan`, and only a restart helped. Existing data is not touched

## 6.7.21 (2026-12-19)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.20 (2026-12-16)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.17.1 (2026-12-13)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-fireflyiii`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 6.7.17 (2026-12-12)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.15 (2026-12-05)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.14 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.12 (2026-11-28)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
## 6.7.9.1 (2026-11-17)

- Security: warn in the startup log and README while `APP_KEY` is still the shipped default. No default changed.

 
## 6.7.9 (2026-10-16)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.7 (2026-10-10)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.6 (2026-10-03)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.4 (2026-09-26)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.7.3 (2026-09-19)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
 
## 6.6.6 (2026-07-04)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.6.3 (2026-05-22)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.6.2-1 (2026-05-10)
- Fix MariaDB connection on HAOS >=17.3 by forcing IPv4 host resolution (#2688)

## 6.6.2 (2026-05-02)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.6.1 (2026-04-23)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.5.10 (2026-04-23)
- Fix: use service discovery credentials for CREATE DATABASE bootstrap (prevents failure when user-specified credentials lack CREATE privilege)
- Fix: validate DB_DATABASE name to prevent SQL injection in bootstrap SQL statement
- Fix: DB_PASSWORD is no longer logged to addon logs

## 6.5.9 (2026-03-28)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
- Fix: mariadb_addon now respects user-configured DB_USERNAME, DB_PASSWORD, and DB_DATABASE options instead of always using service discovery credentials

## 6.5.6 (2026-03-21)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.5.4 (2026-03-07)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.5.1 (2026-02-28)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.23 (2026-02-21)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.18 (2026-02-14)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.16 (2026-01-21)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.15 (2026-01-08)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20260101.1 (2026-01-03)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.14 (2025-12-20)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.9 (2025-11-29)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.8 (2025-11-15)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.4 (2025-11-08)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "6.4.3" (2025-11-01)
- Minor bugs fixed

## 6.4.3 (2025-11-01)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.4.2 (2025-10-11)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
## 6.4.0-3 (2025-09-21)
- Minor bugs fixed
## 6.4.0-2 (2025-09-21)
- Minor bugs fixed

## 6.4.0 (2025-09-20)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.3.2 (2025-08-23)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.21 (2025-07-18)
- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)
## 6.2.20 (2025-07-05)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.18 (2025-06-21)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.17 (2025-06-13)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.16 (2025-05-31)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.12 (2025-05-17)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20241231 (2025-05-10)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.12 (2025-04-26)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20241231 (2025-04-19)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.10 (2025-03-29)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.9 (2025-03-15)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250222.5 (2025-03-01)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250220.2 (2025-02-22)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250220.1 (2025-02-21)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.2.6 (2025-02-15)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250205.2-2 (2025-02-09)

- Minor bugs fixed

## 20250205.2-1 (2025-02-09)

- Try adapt new logic

## 20250205.2 (2025-02-08)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250119.1 (2025-01-25)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250106.1 (2025-01-11)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 20250101.1 (2025-01-04)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.25 (2024-12-21)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.24 (2024-11-25)

- Minor bugs fixed

## 6.1.22 (2024-11-16)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.21 (2024-10-05)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.19 (2024-07-27)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.18 (2024-06-22)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.17 (2024-06-16)

- Minor bugs fixed

## 6.1.16 (2024-05-25)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.15 (2024-04-27)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.13 (2024-04-06)

- Update to latest version from firefly-iii/firefly-iii (changelog : https://github.com/firefly-iii/firefly-iii/releases)

## 6.1.12 (2024-03-23)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.10 (2024-03-09)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.9 (2024-02-10)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.7 (2024-01-27)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.6 (2024-01-13)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.4 (2024-01-06)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.1 (2023-12-30)

- Update to latest version from firefly-iii/firefly-iii

## 6.1.0 (2023-12-23)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.30 (2023-11-04)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.27 (2023-10-20)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.26 (2023-09-30)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.25 (2023-09-23)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.24 (2023-09-16)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.23-2 (2023-09-09)

- Minor bugs fixed

## 6.0.23 (2023-09-09)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.22 (2023-09-02)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.20 (2023-08-19)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.19 (2023-07-29)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.18 (2023-07-22)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.16 (2023-07-01)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.15 (2023-06-24)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.13 (2023-06-17)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.11 (2023-06-03)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.10 (2023-05-13)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.9 (2023-04-29)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.8 (2023-04-21)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.7 (2023-04-15)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.6 (2023-04-08)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.5 (2023-03-24)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.4 (2023-03-18)

- Update to latest version from firefly-iii/firefly-iii

## 6.0.1 (2023-03-11)

- Update to latest version from firefly-iii/firefly-iii
- Implemented healthcheck

## 6.0.0 (2023-03-04)

- MAJOR CHANGE, BACKUP DATABASE AND ADDON BEFORE UPDATING
- Update to latest version from firefly-iii/firefly-iii

## 5.7.18 (2023-01-07)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.17 (2022-12-31)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.16 (2022-12-25)

- Update to latest version from firefly-iii/firefly-iii
- WARNING : update to supervisor 2022.11 before installing

## 5.7.15 (2022-11-02)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.14-2 (2022-10-29)

- Fix bug #530

## 5.7.14 (2022-10-20)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.13 (2022-10-18)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.12 (2022-09-13)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.11 (2022-09-09)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.10 (2022-07-23)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.9 (2022-06-02)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.6 (2022-05-19)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.5 (2022-05-10)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.5 (2022-05-05)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.4 (2022-05-03)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.2 (2022-04-12)

- Update to latest version from firefly-iii/firefly-iii

## 5.7.1 (2022-04-05)

- Update to latest version from firefly-iii/firefly-iii
- Add codenotary sign

## 5.6.16 (2022-03-01)

- Update to latest version from firefly-iii/firefly-iii
- Allow base64 keys
- Show cron jobs messages in log

## 5.6.14 (2022-02-07)

- Update to latest version from firefly-iii/firefly-iii

## 5.6.13 (2022-01-31)

- Update to latest version from firefly-iii/firefly-iii
- Silent mode added : hides output of the app if no errors
- Correct permissions
- Allowed automatic update in hourly, daily or weekly setting from addon options

## 5.6.10 (2022-01-09)

- Update to latest version from firefly-iii/firefly-iii

## 5.6.9 (2022-01-04)

- Update to latest version from firefly-iii/firefly-iii

## 5.6.8 (2021-12-29)

- Update to latest version from firefly-iii/firefly-iii
- Initial release
