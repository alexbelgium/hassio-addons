 
## 3.22.25 (2027-01-02)
- Update to latest version from wiserain/flexget

## 3.22.23.1 (2026-12-22)
- Add ingress: the web interface opens from the Home Assistant sidebar. The direct port is unchanged
 
## 3.22.23 (2026-12-19)
- Update to latest version from wiserain/flexget
 
## 3.22.17.1 (2026-12-12)
- ⚠ Configuration moved from `/homeassistant/addons_config/flexget` to this app's own config folder (`/app_configs/xxx-flexget`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)

## 3.22.17 (2026-12-10)
- Update to latest version from wiserain/flexget
 
## 3.22.14 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from wiserain/flexget
 
## 3.22.13 (2026-11-22)
- Update to latest version from wiserain/flexget
## 3.22.12.1 (2026-11-17)

- Security: warn in the startup log and README while `WebuiPass` is still the shipped default. No default changed.

 
## 3.22.12 (2026-11-16)
- Update to latest version from wiserain/flexget
 
## 3.22.10 (2026-11-07)
- Update to latest version from wiserain/flexget
 
## 3.22.9 (2026-11-06)
- Update to latest version from wiserain/flexget
 
## 3.22.6 (2026-10-27)
- Update to latest version from wiserain/flexget
 
## 3.22.4 (2026-10-17)
- Update to latest version from wiserain/flexget

## 3.22.2 (2026-10-10)
- Update to latest version from wiserain/flexget (fixes #3102)
- Fix updater: exclude the upstream `ci` Docker Hub tag, which `sort -V` ranked above every numbered release and froze updates at 3.20.9
 
## 3.20.9 (2026-09-05)
- Update to latest version from wiserain/flexget
- Upstream tag : ci
 
## 3.20.8 (2026-08-29)
- Update to latest version from wiserain/flexget
 
## 3.20.6 (2026-08-22)
- Update to latest version from wiserain/flexget
 
## 3.20.5 (2026-08-15)
- Update to latest version from wiserain/flexget
 
## 3.20.2 (2026-08-08)
- Update to latest version from wiserain/flexget
 
## 3.19.31 (2026-08-01)
- Update to latest version from wiserain/flexget
 
## 3.19.30 (2026-07-25)
- Update to latest version from wiserain/flexget
 
## 3.19.28 (2026-07-22)
- Update to latest version from wiserain/flexget
 
## 3.19.26 (2026-07-04)
- Update to latest version from wiserain/flexget
 
## 3.19.25 (2026-06-23)
- Update to latest version from wiserain/flexget
 
## 3.19.24 (2026-06-20)
- Update to latest version from wiserain/flexget
 
## 3.19.23 (2026-06-06)
- Update to latest version from wiserain/flexget

## 3.19.22 (2026-05-30)
- Update to latest version from wiserain/flexget

## 3.19.21 (2026-05-23)
- Update to latest version from wiserain/flexget

## 3.19.19 (2026-05-16)
- Update to latest version from wiserain/flexget

## 3.19.16 (2026-05-09)
- Update to latest version from wiserain/flexget

## 3.19.15 (2026-05-02)
- Update to latest version from wiserain/flexget

## 3.19.14 (2026-04-25)
- Update to latest version from wiserain/flexget

## 3.19.12 (2026-04-18)
- Update to latest version from wiserain/flexget

## 3.19.10 (2026-04-11)
- Update to latest version from wiserain/flexget

## 3.19.9 (2026-04-04)
- Update to latest version from wiserain/flexget

## 3.19.5 (2026-03-28)
- Update to latest version from wiserain/flexget

## 3.19.3 (2026-03-21)
- Update to latest version from wiserain/flexget

## 3.19.1 (2026-03-14)
- Update to latest version from wiserain/flexget

## 3.19.0 (2026-03-07)
- Update to latest version from wiserain/flexget

## 3.18.52 (2026-02-28)
- Update to latest version from wiserain/flexget

## 3.18.48 (2026-02-23)
- Update to latest version from wiserain/flexget

## 3.18.46 (2026-02-14)
- Update to latest version from wiserain/flexget

## 3.18.43 (2026-02-07)
- Update to latest version from wiserain/flexget

## 3.18.42 (2026-01-31)
- Update to latest version from wiserain/flexget

## 3.18.39 (2026-01-24)
- Update to latest version from wiserain/flexget

## 3.18.38 (2026-01-17)
- Update to latest version from wiserain/flexget

## 3.18.35 (2026-01-10)
- Update to latest version from wiserain/flexget

## 3.18.34 (2026-01-03)
- Update to latest version from wiserain/flexget

## 3.18.33 (2025-12-27)
- Update to latest version from wiserain/flexget

## 3.18.32 (2025-12-20)
- Update to latest version from wiserain/flexget

## 3.18.31 (2025-12-13)
- Update to latest version from wiserain/flexget

## 3.18.29 (2025-12-06)
- Update to latest version from wiserain/flexget

## 3.18.27 (2025-11-29)
- Update to latest version from wiserain/flexget

## 3.18.24 (2025-11-22)
- Update to latest version from wiserain/flexget

## 3.18.23 (2025-11-15)
- Update to latest version from wiserain/flexget

## 3.18.21 (2025-11-08)
- Update to latest version from wiserain/flexget
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "3.18.20" (2025-11-01)
- Minor bugs fixed

## 3.18.20 (2025-11-01)
- Update to latest version from wiserain/flexget
## "3.18.18" (2025-10-25)
- Minor bugs fixed

## 3.18.18 (2025-10-25)
- Update to latest version from wiserain/flexget
## "3.18.16" (2025-10-18)
- Minor bugs fixed

## 3.18.16 (2025-10-18)
- Update to latest version from wiserain/flexget

## 3.18.14 (2025-10-11)
- Update to latest version from wiserain/flexget

## 3.18.13 (2025-10-04)
- Update to latest version from wiserain/flexget

## 3.18.11 (2025-09-27)
- Update to latest version from wiserain/flexget

## 3.18.9 (2025-09-20)
- Update to latest version from wiserain/flexget

## 3.18.7 (2025-09-13)
- Update to latest version from wiserain/flexget

## 3.18.5 (2025-09-06)
- Update to latest version from wiserain/flexget

## 3.18.1 (2025-08-30)
- Update to latest version from wiserain/flexget

## 3.17.14 (2025-08-23)
- Update to latest version from wiserain/flexget

## 3.17.11 (2025-08-16)
- Update to latest version from wiserain/flexget

## 3.17.6 (2025-08-09)
- Update to latest version from wiserain/flexget

## 3.17.2 (2025-08-02)
- Update to latest version from wiserain/flexget

## 3.17.0 (2025-07-26)
- Update to latest version from wiserain/flexget

## 3.16.14 (2025-07-19)
- Update to latest version from wiserain/flexget
## 3.16.13 (2025-07-12)

- Update to latest version from wiserain/flexget

## 3.16.12 (2025-07-05)

- Update to latest version from wiserain/flexget

## 3.16.9 (2025-06-28)

- Update to latest version from wiserain/flexget

## 3.16.6 (2025-06-21)

- Update to latest version from wiserain/flexget

## 3.16.5 (2025-06-14)

- Update to latest version from wiserain/flexget

## 3.16.3 (2025-05-31)

- Update to latest version from wiserain/flexget

## 3.16.0 (2025-05-24)

- Update to latest version from wiserain/flexget

## 3.15.42 (2025-05-17)

- Update to latest version from wiserain/flexget

## 3.15.40 (2025-05-10)

- Update to latest version from wiserain/flexget

## 3.15.38 (2025-05-03)

- Update to latest version from wiserain/flexget

## 3.15.37 (2025-04-26)

- Update to latest version from wiserain/flexget

## 3.15.34 (2025-04-19)

- Update to latest version from wiserain/flexget

## 3.15.31 (2025-04-05)

- Update to latest version from wiserain/flexget

## 3.15.30 (2025-03-29)

- Update to latest version from wiserain/flexget

## 3.15.29 (2025-03-22)

- Update to latest version from wiserain/flexget

## 3.15.26 (2025-03-15)

- Update to latest version from wiserain/flexget

## 3.15.22 (2025-03-08)

- Update to latest version from wiserain/flexget

## 3.15.17 (2025-03-01)

- Update to latest version from wiserain/flexget

## 3.15.11 (2025-02-22)

- Update to latest version from wiserain/flexget

## 3.15.6 (2025-02-15)

- Update to latest version from wiserain/flexget

## 3.14.4 (2025-02-08)

- Update to latest version from wiserain/flexget

## 3.13.26 (2025-02-01)

- Update to latest version from wiserain/flexget

## 3.13.23 (2025-01-25)

- Update to latest version from wiserain/flexget

## 3.13.16 (2025-01-18)

- Update to latest version from wiserain/flexget

## 3.13.11 (2025-01-11)

- Update to latest version from wiserain/flexget

## 3.13.5 (2024-12-28)

- Update to latest version from wiserain/flexget

## 3.13.4 (2024-12-21)

- Update to latest version from wiserain/flexget

## 3.13.1 (2024-12-14)

- Update to latest version from wiserain/flexget

## 3.12.1 (2024-12-07)

- Update to latest version from wiserain/flexget

## 3.11.58 (2024-11-23)

- Update to latest version from wiserain/flexget

## 3.11.57 (2024-11-16)

- Update to latest version from wiserain/flexget

## 3.11.56 (2024-11-09)

- Update to latest version from wiserain/flexget

## 3.11.52 (2024-11-02)

- Update to latest version from wiserain/flexget

## 3.11.49 (2024-10-19)

- Update to latest version from wiserain/flexget

## 3.11.48 (2024-10-12)

- Update to latest version from wiserain/flexget

## 3.11.46 (2024-09-21)

- Update to latest version from wiserain/flexget

## 3.11.45 (2024-09-14)

- Update to latest version from wiserain/flexget

## 3.11.43 (2024-08-17)

- Update to latest version from wiserain/flexget

## 3.11.42 (2024-08-10)

- Update to latest version from wiserain/flexget

## 3.11.41 (2024-07-20)

- Update to latest version from wiserain/flexget

## 3.11.40 (2024-07-13)

- Update to latest version from wiserain/flexget

## 3.11.39 (2024-06-22)

- Update to latest version from wiserain/flexget

## 3.11.37 (2024-06-15)

- Update to latest version from wiserain/flexget

## 3.11.36 (2024-06-08)

- Update to latest version from wiserain/flexget

## 3.11.35 (2024-06-01)

- Update to latest version from wiserain/flexget

## 3.11.34 (2024-05-25)

- Update to latest version from wiserain/flexget

## 3.11.33 (2024-05-11)

- Update to latest version from wiserain/flexget

## 3.11.30 (2024-05-04)

- Update to latest version from wiserain/flexget

## 3.11.29 (2024-04-27)

- Update to latest version from wiserain/flexget

## 3.11.28 (2024-04-20)

- Update to latest version from wiserain/flexget

## 3.11.27 (2024-03-30)

- Update to latest version from wiserain/flexget

## 3.11.26 (2024-03-23)

- Update to latest version from wiserain/flexget

## 3.11.23 (2024-03-16)

- Update to latest version from wiserain/flexget

## 3.11.22 (2024-03-09)

- Update to latest version from wiserain/flexget

## 3.11.19 (2024-02-24)

- Update to latest version from wiserain/flexget

## 3.11.18 (2024-02-17)

- Update to latest version from wiserain/flexget

## 3.11.17 (2024-02-10)

- Update to latest version from wiserain/flexget

## 3.11.14 (2024-02-03)

- Update to latest version from wiserain/flexget

## 3.11.12 (2024-01-27)

- Update to latest version from wiserain/flexget

## 3.11.10 (2024-01-20)

- Update to latest version from wiserain/flexget

## 3.11.7 (2024-01-13)

- Update to latest version from wiserain/flexget

## 3.11.6 (2024-01-06)

- Update to latest version from wiserain/flexget

## 3.11.3 (2023-12-30)

- Update to latest version from wiserain/flexget

## 3.10.6 (2023-12-16)

- Update to latest version from wiserain/flexget

## 3.10.4 (2023-12-09)

- Update to latest version from wiserain/flexget

## 3.10.2 (2023-12-02)

- Update to latest version from wiserain/flexget

## 3.10.1 (2023-11-25)

- Update to latest version from wiserain/flexget

## 3.9.19 (2023-11-18)

- Update to latest version from wiserain/flexget

## testing-79 (2023-06-10)

- Update to latest version from wiserain/flexget

## 3.7.4 (2023-06-03)

- Update to latest version from wiserain/flexget

## 3.7.2 (2023-05-27)

- Update to latest version from wiserain/flexget

## 3.7.0 (2023-05-13)

- Update to latest version from wiserain/flexget

## 3.6.7 (2023-05-06)

- Update to latest version from wiserain/flexget

## 3.6.4 (2023-04-29)

- Update to latest version from wiserain/flexget

## 3.6.3 (2023-04-22)

- Update to latest version from wiserain/flexget

## 3.6.2 (2023-04-15)

- Update to latest version from wiserain/flexget

## 3.5.36 (2023-04-08)

- Update to latest version from wiserain/flexget

## 3.5.34 (2023-03-25)

- Update to latest version from wiserain/flexget

## 3.5.32 (2023-03-18)

- Update to latest version from wiserain/flexget

## 3.5.30 (2023-03-11)

- Update to latest version from wiserain/flexget
- Implemented healthcheck

## 3.5.29 (2023-03-04)

- Update to latest version from wiserain/flexget

## 3.5.27 (2023-02-25)

- Update to latest version from wiserain/flexget

## 3.5.25 (2023-02-19)

- Update to latest version from wiserain/flexget

## 3.5.22 (2023-02-11)

- Update to latest version from wiserain/flexget

## 3.5.21 (2023-01-28)

- Update to latest version from wiserain/flexget

## 3.5.18 (2023-01-21)

- Update to latest version from wiserain/flexget

## 3.5.17 (2023-01-07)

- Update to latest version from wiserain/flexget

## 3.5.15 (2022-12-31)

- Update to latest version from wiserain/flexget

## 3.5.13 (2022-12-25)

- Update to latest version from wiserain/flexget

## 3.5.11 (2022-12-17)

- Update to latest version from wiserain/flexget

## 3.5.9 (2022-12-10)

- Update to latest version from wiserain/flexget

## 3.5.6 (2022-12-03)

- Update to latest version from wiserain/flexget
- WARNING : update to supervisor 2022.11 before installing

## 3.5.5 (2022-11-12)

- Update to latest version from wiserain/flexget

## 3.5.2 (2022-11-05)

- Update to latest version from wiserain/flexget

## 3.4.2 (2022-10-29)

- Update to latest version from wiserain/flexget

## 3.4.0 (2022-10-27)

- Update to latest version from wiserain/flexget

## 3.3.39 (2022-10-22)

- Update to latest version from wiserain/flexget

## 3.3.35 (2022-10-15)

- Update to latest version from wiserain/flexget

## 3.3.31 (2022-10-08)

- Update to latest version from wiserain/flexget

## 3.3.30 (2022-09-24)

- Update to latest version from wiserain/flexget

## 3.3.26 (2022-09-10)

- Update to latest version from wiserain/flexget
- Default password homeassistant123

## 3.3.25 (2022-09-03)

- Update to latest version from wiserain/flexget

## 3.3.24 (2022-08-13)

- Update to latest version from wiserain/flexget

## 3.3.22 (2022-07-30)

- Update to latest version from wiserain/flexget

## 3.3.21 (2022-07-16)

- Update to latest version from wiserain/flexget

## 3.3.19 (2022-07-05)

- Update to latest version from flexget/flexget

## 3.3.18 (2022-06-25)

- Update to latest version from flexget/flexget

## 3.3.17 (2022-06-14)

- Update to latest version from flexget/flexget
- Addition of media folder mapping

## 3.3.15 (2022-06-04)

- Update to latest version from flexget/flexget

## 3.3.14 (2022-05-26)

- Update to latest version from flexget/flexget

## 3.3.12 (2022-05-24)

- Update to latest version from flexget/flexget

## 3.3.10 (2022-05-19)

- Update to latest version from flexget/flexget

## 3.3.9 (2022-05-10)

- Update to latest version from flexget/flexget

## 3.3.8 (2022-04-05)

- Update to latest version from flexget/flexget

## 3.3.7 (2022-04-02)

- Update to latest version from flexget/flexget

## 3.3.6 (2022-03-31)

- Update to latest version from flexget/flexget

## 3.3.5 (2022-03-28)

- Update to latest version from flexget/flexget

## 3.3.4 (2022-03-24)

- Update to latest version from flexget/flexget
- Add codenotary sign

## 3.3.3 (2022-03-11)

- Update to latest version from flexget/flexget

## 3.3.2 (2022-03-01)

- Update to latest version from flexget/flexget

## 3.3.1 (2022-02-24)

- Update to latest version from flexget/flexget

## 3.3.0 (2022-02-15)

- Update to latest version from flexget/flexget

## 3.2.18 (2022-02-07)

- Update to latest version from flexget/flexget

## 3.2.17 (2022-02-04)

- Update to latest version from flexget/flexget
- Addition of FG_LOG_LEVEL

## 3.2.16 (2022-01-27)

- Update to latest version from flexget/flexget

## 3.2.15 (2022-01-24)

- Update to latest version from flexget/flexget

## 3.2.14 (2022-01-23)

- Update to latest version from flexget/flexget

## 3.2.13 (2022-01-22)

- Update to latest version from flexget/flexget

## 3.2.12 (2022-01-21)

- Update to latest version from flexget/flexget

## 3.2.11 (2022-01-20)

- Update to latest version from flexget/flexget

## 3.2.10 (2022-01-19)

- Update to latest version from flexget/flexget

## 3.2.9 (2022-01-18)

- Update to latest version from flexget/flexget
- Working again with new config location

## 3.2.8 (2022-01-07)

- Update to latest version from flexget/flexget

## 3.2.7 (2021-12-23)

- Update to latest version from flexget/flexget

## 3.2.6 (2021-12-16)

- Update to latest version from flexget/flexget

## 3.2.5 (2021-12-16)

- Update to latest version from flexget/flexget
- New standardized logic for Dockerfile build and packages installation

## 3.2.4 (2021-12-08)

- Update to latest version from flexget/flexget

## 3.2.3 (2021-12-04)

- Update to latest version from flexget/flexget

## 3.2.2 (2021-11-30)

- Update to latest version from flexget/flexget

## 3.2.1 (2021-11-26)

- Update to latest version from flexget/flexget

## 3.2.0 (2021-11-25)

- Update to latest version from flexget/flexget

## 3.1.155 (2021-11-24)

- Update to latest version from flexget/flexget

## 3.1.154 (2021-11-23)

- Update to latest version from flexget/flexget

## 3.1.153 (2021-11-16)

- Update to latest version from flexget/flexget

## 3.1.152 (2021-11-14)

- Update to latest version from flexget/flexget

## 3.1.151 (2021-11-13)

- Update to latest version from flexget/flexget

## 3.1.150 (2021-11-11)

- Update to latest version from flexget/flexget

## 3.1.149 (2021-10-31)

- Update to latest version from flexget/flexget

## 3.1.148 (2021-10-28)

- Update to latest version from flexget/flexget

## 3.1.146 (2021-10-26)

- Update to latest version from flexget/flexget

## 3.1.144 (2021-10-23)

- Update to latest version from flexget/flexget

## 3.1.142 (2021-10-21)

- Update to latest version from flexget/flexget

## 3.1.140 (2021-10-19)

- Update to latest version from flexget/flexget

## 3.1.139 (2021-10-16)

- Update to latest version from flexget/flexget

## 3.1.138 (2021-10-15)

- Update to latest version from flexget/flexget

## 3.1.137 (2021-09-08)

- Update to latest version from flexget/flexget

## 3.1.136 (2021-09-02)

- Update to latest version from flexget/flexget

## 3.1.135 (2021-08-11)

- Update to latest version from flexget/flexget

## 3.1.134 (2021-08-05)

- Update to latest version from flexget/flexget

## 3.1.133 (2021-07-23)

- Update to latest version from flexget/flexget

## 3.1.132 (2021-07-12)

- Update to latest version from flexget/flexget

## 3.1.131 (2021-07-01)

- Update to latest version from flexget/flexget

- :arrow_up: Initial release
