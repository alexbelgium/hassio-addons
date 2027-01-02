 
## 29.0.0 (2027-01-02)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
## 28.5.0.2 (2026-12-28)

- The add-on is now stopped during its Home Assistant backup (`backup: cold`), so its SQLite database and git repositories are consistent

## 28.5.0.1 (2026-12-22)

- Fix: each start deleted every line of `app.ini` that contained `PROTOCOL`, `DOMAIN`, `ROOT_URL`, `CERT_FILE`, `KEY_FILE` or `APP_NAME`, whatever its section: for example `PROTOCOL` of the mailer, `SSH_DOMAIN` or `EMAIL_DOMAIN_ALLOWLIST`. The add-on options now change only their own setting. **Settings that were already deleted do not come back: check `app.ini` and add them again**
- Fix: `PROTOCOL=http` could be added to other sections, after any line that contained `server`. Remove it there if you see it, for example in `[mailer]`
- Fix: the `APP_NAME` option had no effect
- If the `ROOT_URL` option is empty, a `ROOT_URL` written in `app.ini` is now kept

## 28.5.0 (2026-12-19)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 28.4.0 (2026-11-16)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 28.3.0 (2026-11-06)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 28.2.0 (2026-10-24)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 28.1.0 (2026-10-10)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 28.0.0 (2026-10-03)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 1.27.3 (2026-09-05)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 1.27.2 (2026-08-15)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 1.27.1 (2026-08-01)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
 
## 1.27.0 (2026-07-22)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
## 1.27 (15-07-2026)
- Fix the Gitea add-on HEALTHCHECK to work correctly when SSL is enabled, so Home Assistant can accurately report the add-on's health status regardless of whether the instance uses HTTP or HTTPS.
 
## 1.26.4 (2026-06-23)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
## 1.26.2-3 (19-06-2026)
- Minor bugs fixed

## 1.26.2-2 (2026-06-19)
- Expose app.ini in the app_config folder so users can edit it directly via the HA file editor

## 1.26.2-1 (2026-06-19)
- Fix SSH authentication failing with `chroot("/var/empty"): Operation not permitted [preauth]` by allowing `capability sys_chroot` in the AppArmor profile, which sshd needs for privilege-separation (#2653)

## 1.26.2 (2026-05-22)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.26.1 (2026-04-25)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.26.0 (2026-04-23)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.25.5 (2026-03-14)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.25.4 (2026-01-24)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.25.3 (2025-12-20)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.25.2 (2025-11-29)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.25.1 (2025-11-08)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "1.25.0" (2025-11-01)
- Minor bugs fixed

## 1.25.0 (2025-11-01)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.24.6 (2025-09-13)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.24.5 (2025-08-16)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.24.4 (2025-08-09)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.24.3 (2025-07-18)
- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)
## 1.24.2 (2025-06-21)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.24.0 (2025-06-13)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.8 (2025-05-17)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.7 (2025-04-12)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.6 (2025-03-29)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.5 (2025-03-08)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.4 (2025-02-21)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.3 (2025-02-08)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.23.1 (2025-01-11)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.22.6 (2024-12-14)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.22.4 (2024-11-30)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.22.3 (2024-10-12)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.22.2 (2024-09-07)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.22.1 (2024-07-06)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.22.0 (2024-06-01)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.21.11 (2024-04-20)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.21.10 (2024-03-30)

- Update to latest version from go-gitea/gitea (changelog : https://github.com/go-gitea/gitea/releases)

## 1.21.9 (2024-03-23)

- Update to latest version from go-gitea/gitea

## 1.21.8 (2024-03-16)

- Update to latest version from go-gitea/gitea

## 1.21.7 (2024-03-02)

- Update to latest version from go-gitea/gitea

## 1.21.6-2 (2024-02-27)

- Minor bugs fixed

## 1.21.6 (2024-02-24)

- Update to latest version from go-gitea/gitea

## 1.21.5 (2024-02-03)

- Update to latest version from go-gitea/gitea

## 1.21.4 (2024-01-20)

- Update to latest version from go-gitea/gitea

## 1.21.3 (2023-12-23)

- Update to latest version from go-gitea/gitea

## 1.21.2 (2023-12-14)

- Update to latest version from go-gitea/gitea

## 1.21.1 (2023-11-28)

- Update to latest version from go-gitea/gitea

## 1.21.0-3 (2023-11-21)

- Minor bugs fixed

## 1.21.0 (2023-11-15)

- Update to latest version from go-gitea/gitea

## 1.20.5 (2023-10-03)

- Update to latest version from go-gitea/gitea

## 1.20.4-4 (2023-09-23)

- Minor bugs fixed

## 1.20.4-2 (2023-09-09)

- Minor bugs fixed

## 1.20.4 (2023-09-08)

- Update to latest version from go-gitea/gitea

## 1.20.3 (2023-08-21)

- Update to latest version from go-gitea/gitea

## 1.20.2 (2023-08-05)

- Update to latest version from go-gitea/gitea

## 1.20.1 (2023-07-22)

- Update to version 1.20.1 from go-gitea/gitea

## 1.20.0-2 (2023-07-17)

- Minor bugs fixed

## 1.20.0 (2023-07-17)

- Update to latest version from go-gitea/gitea

## 1.19.4 (2023-07-05)

- Update to latest version from go-gitea/gitea

## 1.19.3 (2023-05-05)

- Update to latest version from go-gitea/gitea

## 1.19.2 (2023-04-28)

- Update to latest version from go-gitea/gitea

## 1.19.1 (2023-04-13)

- Update to latest version from go-gitea/gitea

## 1.19.0 (2023-03-24)

- Update to latest version from go-gitea/gitea
- Implemented healthcheck

## 1.18.5 (2023-02-23)

- Update to latest version from go-gitea/gitea

## 1.18.4 (2023-02-20)

- Update to latest version from go-gitea/gitea

## 1.18.3 (2023-01-23)

- Update to latest version from go-gitea/gitea

## 1.18.2 (2023-01-21)

- Update to latest version from go-gitea/gitea

## 1.18.1 (2023-01-19)

- Update to latest version from go-gitea/gitea

## 1.18.0 (2022-12-31)

- Update to latest version from go-gitea/gitea
- WARNING : update to supervisor 2022.11 before installing

## 1.17.4 (2022-12-22)

- Update to version 1.17.4 from go-gitea/gitea

## 1.17.3 (2022-10-17)

- Update to version 1.17.3 from go-gitea/gitea

## 1.17.2.1 (2022-09-26)

- fixed error with ssl

## 1.17.2 (2022-09-07)

- Update to version 1.17.2 from go-gitea/gitea

## 1.17.1 (2022-09-01)

- Update to latest version from go-gitea/gitea
