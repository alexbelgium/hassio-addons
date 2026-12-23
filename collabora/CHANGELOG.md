## 26.04.7.1.1.1 (2026-12-22)

- Fix: with `ssl: true`, the health check still used http, so the add-on was always shown as unhealthy, and could be restarted again and again if its watchdog was on

## 26.04.7.1.1 (2026-12-19)
- Update to latest version from collabora/code
 
## 26.04.6.2.1 (2026-11-21)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from collabora/code
 
## 26.04.6.1.1 (2026-11-08)
- Update to latest version from collabora/code
 
## 26.04.5.2.1 (2026-10-24)
- Update to latest version from collabora/code
 
## 26.04.5.1.1 (2026-10-10)
- Update to latest version from collabora/code
 
## 26.04.4.2.1 (2026-09-24)
- Update to latest version from collabora/code
 
## 26.04.4.1.1 (2026-09-19)
- Update to latest version from collabora/code
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 26.04.3.2.1 (2026-09-05)
- Update to latest version from collabora/code
 
## 26.04.3.1.1 (2026-08-13)
- Update to latest version from collabora/code
 
## 26.04.2.4.1 (2026-07-26)
- Rebuild on a Debian base: upstream turned collabora/code into a distroless image with no shell, which broke the addon build entirely. collabora/code stays the tracked upstream image in build.json, but is now a build stage whose payload is copied onto ghcr.io/hassio-addons/debian-base, and the addon ships its own launcher in place of the removed /start-collabora-online.sh
- build.json names the architecture explicitly again (`collabora/code:latest-amd64` and `collabora/code:latest-arm64`). The builder never passes `--platform`, so the tag is the only thing that decides which binaries land in the addon
- Restore the file capabilities on `coolforkit-caps` and `coolmount`. The official image carries them as extended attributes, which `COPY --from` does not transfer, and without them Collabora starts but cannot open any document
- The certificates for `ssl: true` are read from the copies in /etc/coolwsd rather than from /ssl directly, which Collabora could not read as uid 1001 when the private key is root-only
- Make the `ssl` option authoritative even when `extra_params` is empty or customized. `ssl: false` now always disables Collabora's internal HTTPS instead of silently falling back to its default self-signed TLS
- Fix version numbering: releases on CollaboraOnline/online are now Helm charts only, which had renumbered the addon from 25.4.9.2 down to 1.3.0 and hid updates. The version is tracked from the collabora/code Docker Hub tags again
- `server_name` is now passed to Collabora, fixing `Your browser has been unable to connect to the Collabora server` behind a reverse proxy
- `domain1` was never passed to Collabora at all (the script read a `domain` option that does not exist, and recent Collabora releases dropped that variable). It is now deprecated and applied as `server_name`
- `aliasgroup*` values are normalised: unescaped, escaped and double-escaped dots all produce the correct regex, and the value handed to Collabora is printed in the log
- Added `ssl_termination`, needed when `ssl` is false but Collabora is reached over https through a reverse proxy
- Added `aliasgroup2` and `aliasgroup3` for additional Nextcloud servers
- `cert_domain` is now a string (it is a certificate common name) and is passed to Collabora
- Documented the above, and corrected the README which asked for two backslashes where Collabora expects one
 
## 1.3.0 (2026-07-16)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)
 
## 1.2.2 (2026-07-04)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)
 
## 1.2.1 (2026-06-27)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)
 
## 1.2.0 (2026-06-23)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.9.2 (2026-03-14)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.9 (2026-02-14)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.8.1 (2026-01-30)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.7 (2026-01-16)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.8 (2025-12-20)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.7.3 (2025-12-13)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "25.4.7" (2025-11-01)
- Minor bugs fixed

## 25.4.7 (2025-11-01)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.6 (2025-10-04)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)
## 25.4.5-12 (2025-09-16)
- Minor bugs fixed
## 25.4.5-11 (2025-08-28)
- Minor bugs fixed
## 25.4.5-10 (2025-08-28)
- Minor bugs fixed
## 25.4.5-7 (2025-08-29)
- Avoid generating default SSL certificate when custom certificates are provided
## 25.4.5-6 (2025-08-28)
- Add option to use own SSL certificates
## 25.4.5-5 (2025-08-27)
- Minor bugs fixed
## 25.4.5-4 (2025-08-27)
- Minor bugs fixed
## 25.4.5-3 (2025-08-25)
- Minor bugs fixed
## 25.4.5-2 (2025-08-25)
- Minor bugs fixed

## 25.4.5 (2025-08-23)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)

## 25.4.4 (2025-08-09)
- Update to latest version from CollaboraOnline/online (changelog : https://github.com/CollaboraOnline/online/releases)
## 25.04.4.2.2-6 (2025-08-06)
- Minor bugs fixed
## 25.04.4.2.2-5 (2025-08-05)
- Expose additional Collabora environment options
- Persist coolwsd.xml in /config and symlink original path
## 25.04.4.2.2-4 (2025-08-05)
- Minor bugs fixed
## 25.04.4.2.2-3 (2025-08-05)
- Minor bugs fixed
## 25.04.4.2.2-2 (2025-08-04)
- Minor bugs fixed
## 25.04.4.2.2 (2025-08-03)

- Run Collabora as the non-root `cool` user via ha_entrypoint to fix startup failure
- Set ha_entrypoint as container entrypoint and default to `/usr/bin/env`

## 25.04.4.2.1 (2025-08-02)

- Initial release
- Start Collabora Online via service and expose domain/credential options for Nextcloud integration
- Remove unused auto-app installer to prevent build failure
