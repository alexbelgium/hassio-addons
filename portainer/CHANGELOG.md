## 2.45.6.3 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 2.45.6.2 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 2.45.6.1 (2026-12-21)

- Fix the container console failing with "websocket upgrade request has no Origin header": without `ssl`, nginx no longer removes the browser's `Origin` header before it reaches Portainer (#3386)

## 2.45.6 (2026-12-19)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
 
## 2.45.5 (2026-12-10)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
 
## 2.45.4.1 (2026-12-04)

- Set `CSRF_ALLOW_NO_ORIGIN=1` by default, so Portainer no longer answers "Forbidden" to logged-in requests that carry neither an `Origin` nor a `Sec-Fetch-Site` header. This relaxes Portainer's CSRF protection for such requests; add `CSRF_ALLOW_NO_ORIGIN` with value `0` to `env_vars` to restore it

## 2.45.4 (2026-11-21)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
## 2.45.3.1 (2026-11-17)

- Security: warn in the startup log and README while `password` is still the shipped default. No default changed.

 
## 2.45.3 (2026-10-24)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
 
## 2.45.2 (2026-10-10)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
 
## 2.45.1 (2026-09-19)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 2.45.0 (2026-08-29)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
 
## 2.44.0.1 (2026-08-05)
- Ingress: request uncompressed responses from Portainer so they carry a Content-Length and stay on the Home Assistant relay's buffered path. Portainer compresses its own responses, and the Accept-Encoding strip in proxy_params.conf never applied because the location block declares its own proxy_set_header directives, which makes nginx discard the server-level ones. Partial mitigation for #2766: the page itself and all assets under 4 MB are now buffered, but the two large JavaScript bundles still exceed the relay's 4 MB buffering threshold. Direct access on the web UI port keeps compression
 
## 2.44.0 (2026-08-01)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
 
## 2.43.0.1 (2026-07-24)
- Ingress: disable nginx gzip re-compression of proxied responses so Home Assistant relays them via the buffered path (addresses 502 Bad Gateway via ingress, #2766)

## 2.43.0 (2026-06-27)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.42.0 (2026-05-22)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.41.1 (2026-05-16)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.41.0 (2026-05-02)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.40.0 (2026-03-28)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.39.1 (2026-03-21)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.39.0 (2026-02-28)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.38.1 (2026-02-14)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.38.0 (2026-01-30)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.37.0-2 (2026-01-02)
- Improve Docker socket detection with fallback path logging
- Stop startup when no Docker socket is available

## 2.37.0 (2025-12-13)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.36.0 (2025-11-29)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.33.4 (2025-11-22)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "2.35.0" (2025-10-18)
- Minor bugs fixed

## 2.35.0 (2025-10-18)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.34.0 (2025-09-20)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.33.1 (2025-08-30)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.33.0 (2025-08-23)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)
## 2.32.0-7 (2025-08-13)
- Fix ingress by clearing conflicting security headers

## 2.32.0-6 (2025-07-25)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.31.3 (2025-07-05)
- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.31.2-6 (2025-07-03)

- Minor bugs fixed

## 2.31.2-5 (2025-06-29)

- Minor bugs fixed

## 2.31.2-4 (2025-06-28)

- Improved nginx fix @lmagyar

## 2.31.2-2 (2025-06-28)

- Fixed origin error with ssl

## 2.31.2 (2025-06-28)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.31.1 (2025-06-21)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.31.0 (2025-06-13)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.30.1-2 (2025-05-30)

- Map internal /config to allow for custom scripts execution and variables
- Fix invalid origin

## 2.30.1 (2025-05-24)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.30.0 (2025-05-17)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.29.2 (2025-04-26)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.29.0 (2025-04-19)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.28.1 (2025-03-22)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.27.1 (2025-03-01)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.27.0 (2025-02-21)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.26.1 (2025-01-25)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.26.0 (2025-01-18)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.25.1 (2024-12-21)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.24.1 (2024-12-07)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.24.0 (2024-11-23)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.23.0 (2024-10-19)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.22.0-3 (2024-10-06)

- WARNING : logic change for new installations. Type "empty" in the PASSWORD of the addon to reset the database and have a clean initial set-up. Used for example to restore backups

## 2.22.0 (2024-10-05)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.21.2 (2024-09-28)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.21.1 (2024-09-14)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.21.0 (2024-08-31)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.20.1 (2024-04-13)

- Update to latest version from portainer/portainer (changelog : https://github.com/portainer/portainer/releases)

## 2.20.0 (2024-03-23)

- Update to latest version from portainer/portainer

## 2.19.4-3 (2023-12-11)

- Minor bugs fixed
- When database is reset, the previous one is stored in /share/portainer*$(date +%m-%d-%Y)*$RANDOM".backup. In case of unwanted database wipe, you can therefore restore it from the portainer options

## 2.19.4 (2023-12-09)

- Update to latest version from portainer/portainer

## 2.19.3 (2023-11-25)

- Update to latest version from portainer/portainer

## 2.19.2-3 (2023-11-21)

- Minor bugs fixed

## 2.19.2 (2023-11-18)

- Update to latest version from portainer/portainer

## 2.19.1 (2023-09-23)

- Update to latest version from portainer/portainer

## 2.19.0 (2023-09-09)

- Update to latest version from portainer/portainer

## 2.18.4 (2023-07-08)

- Update to latest version from portainer/portainer

## 2.18.3 (2023-05-27)

- Update to latest version from portainer/portainer

## 2.18.2 (2023-05-06)

- Update to latest version from portainer/portainer

## 2.18.1 (2023-04-21)

- Update to latest version from portainer/portainer
- Feat : addition of Micro Editor to all addons

## 2.17.1-9 (2023-03-11)

- Minor bugs solved
- Revert : disable healthcheck (caused unhealthy status)

## 2.17.1-8 (2023-03-11)

- Minor bugs solved
- Improve healthcheck with /api/status

## 2.17.1-6 (2023-03-11)

- Implemented healthcheck
- Rollback implementation of s6-rc.d from 2.17.1-4 to 2.17.1-2 due to reported issues with addon entities reporting

## 2.17.1 (2023-02-25)

- Update to latest version from portainer/portainer

## 2.17.0 (2023-02-11)

- Update to latest version from portainer/portainer
- WARNING : update to supervisor 2022.11 before installing

## 2.16.2 (2022-11-22)

- Update to latest version from portainer/portainer

## 2.16.1 (2022-11-11)

- Update to latest version from portainer/portainer

## 2.16.0 (2022-11-01)

- Update to latest version from portainer/portainer

## 2.15.1 (2022-09-17)

- Update to latest version from portainer/portainer

## 2.15.0 (2022-09-09)

- Update to latest version from portainer/portainer

## 2.14.2 (2022-07-28)

- Update to latest version from portainer/portainer

## 2.14.1 (2022-07-14)

- Update to latest version from portainer/portainer

## 2.14.0 (2022-06-30)

- Update to latest version from portainer/portainer

## 2.13.1 (2022-05-12)

- BREAKING CHANGE : database is reset and password reset to homeassistant (new portainer stronger password requirement)
- Update to latest version from portainer/portainer

## 2.13.0 (2022-05-10)

- Update to latest version from portainer/portainer
- Add codenotary sign
- Reduce backup size (thanks @lmagyar)

## 2.11.1 (2022-02-10)

- Update to latest version from portainer/portaine@

## 2.11.0 (2022-02-08)

- Update to latest version from portainer/portainer

## 2.11.1 (2022-02-08)

- Update to latest version from portainer/portainer
- New standardized logic for Dockerfile build and packages installation
- Improve architecture detection

## 2.11.0 (2021-12-09)

- Update to latest version from portainer/portainer

## 2.9.3 (2021-11-22)

- Update to latest version from portainer/portainer

## 2.9.2 (2021-10-28)

- Update to latest version from portainer/portainer
- password: define admin password. If kept blank, will allow manual restore of previous backup put in /share

## 2.9.1 (2021-10-11)

- Update to latest version from portainer/portainer
- Enabled https access on same port as http when activating ssl

## 2.9.0 (2021-09-25)

- Update to latest version from portainer/portainer
- Enable stream mode

## 2.6.3 (2021-08-28)

- Update to latest version from portainer/portainer

## 2.6.2 (2021-08-07)

- Update to latest version from portainer/portainer

## 2.6.3 (2021-08-07)

- Update to latest version from lastversion-test-repos/portainer

## 2.6.2 (2021-08-02)

- Update to latest version from portainer/portainer

## 2.6.2 (2021-07-31)

- Update to latest version from portainer/portainer

## 2.6.2 (2021-07-30)

- Update to latest version from portainer/portainer

## 2.6.1 (2021-07-10)

- Update to latest version from portainer/portainer

## 2.6.0 (2021-06-25)

- Update to latest version from portainer/portainer

## 2.5.1 (2021-05-28)

- Update to latest version from portainer/portainer

## 2.5.0 (2021-05-25)

- Update to latest version from portainer/portainer
- Update to latest version from portainer/portainer
- ssl
- ingress with nginx
- password setting through addon option
- webui
