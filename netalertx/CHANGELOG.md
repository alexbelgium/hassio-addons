 
## 26.12.0.1 (2026-12-28)
- Fix the WebUI on the direct port 20211: its API calls used the Home Assistant ingress path and failed (#3470).

## 26.12.0 (2026-12-19)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
## 26.11.1.2 (2026-12-07)
- `ingress_only` now also restricts the GraphQL/MCP backend (port 20212) to localhost.

## 26.11.1.1 (2026-12-06)
- Fix password-protected login redirects through Home Assistant ingress.
- Add an optional `ingress_only` setting to block direct LAN access to the WebUI.

## 26.11.1 (2026-12-05)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
 
## 26.10.28 (2026-10-28)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
 
## 26.10.24 (2026-10-24)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
 
## 26.10.0 (2026-10-03)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 26.9.0 (2026-09-05)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
 
## 26.8.5 (2026-08-08)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
 
## 26.7.1 (2026-07-04)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
## 26.6.3-1 (2026-06-19)
- Suppress the misleading upstream "capabilities audit" ALERT (NET_RAW/NET_ADMIN reported as missing). Under the Home Assistant Supervisor these capabilities are granted but the upstream audit cannot read them, which alarmed users (#2454).

## 26.6.3 (2026-06-05)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 26.5.4 (2026-05-09)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 26.4.6 (2026-04-06)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 26.3.15 (2026-03-21)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
## 26.3.16-6 (19-03-2026)
- Minor bugs fixed
## 26.3.16-5 (19-03-2026)
- Use embedded ingress system

## 26.3.16-1 (17-03-2026)
- Minor bugs fixed
## 26.3.7-3 (07-03-2026)
- Minor bugs fixed
## 26.3.7-2 (07-03-2026)
- Minor bugs fixed

## 26.3.7 (2026-03-07)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
## 26.2.6-4 (18-02-2026)
- Minor bugs fixed
## 26.2.6-3 (17-02-2026)
- Minor bugs fixed
## 26.2.6-2 (17-02-2026)
- Minor bugs fixed
## 26.2.6 (16-02-2026)
- Minor bugs fixed
## 26.2.4 (04-02-2026)
- Minor bugs fixed

## 26.1.17 (2026-01-17)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.11.29-7 (2026-01-10)
- Minor bugs fixed
## 25.11.29-6 (2026-01-10)
- Minor bugs fixed
## 25.11.29-5 (2026-01-10)
- Minor bugs fixed
## 25.11.29-4 (2026-01-10)
- Minor bugs fixed
## 25.11.29-3 (2026-01-07)
- Minor bugs fixed
## 25.11.29-2 (2026-01-06)
- Minor bugs fixed
## 25.11.29 (2025-12-20)
- Minor bugs fixed
## 25.10.1-4 (2025-12-01)
- Minor bugs fixed
## 25.10.1-3 (2025-11-29)
- Breaking change: data directories now use /data symlinks to /config; back up your installation before updating. Migration is supported only from version v25.5.24.
- Added tmpfs support for temporary storage.
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 25.10.1 (2025-10-04)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.8.6 (2025-08-09)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.7.30 (2025-08-01)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
## 25.7.4 (2025-07-05)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.6.7-2 (2025-06-16)

- IPv6 Fix

## 25.6.7 (2025-06-07)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.5.24 (2025-05-24)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.4.14 (2025-04-19)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.4.1 (2025-04-05)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.3.1 (2025-03-01)

- Move to GitHub Container Registry (GHCR)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.2.8-3 (2025-02-09)

- Minor bugs fixed

## 25.2.8-2 (2025-02-09)

- Minor bugs fixed

## 25.2.8 (2025-02-08)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)

## 25.1.19 (2025-01-25)

- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases)
- Update to latest version from jokob-sk/NetAlertX (changelog : https://github.com/jokob-sk/NetAlertX/releases/tag/v24.1.19)

## 25.1.14 (2025-01-16)

- Improve ingress parameters

## 25.1.13 (2025-01-14)

- Automatic configuration of homeassistant local environment
- Add APP_CONF_OVERRIDE option

## 25.1.12 (2025-01-14)

- Addition of ingress

## 25.1.11 (2025-01-12)

- Moving 99-run.sh to cont-init.d
- Docs, symlink test

## 0.0.7

- re-add oneshot type

## 0.0.6

- test symlinks

## 0.0.5

- attempt at starting start.sh, back to prod image

## 0.0.4

- removal of unnecessary files WARNING: dev image

## 0.0.3

- removal of app_conf_override

## 0.0.2

- armv6 removal, host network

## 0.0.1

- Initial commit
