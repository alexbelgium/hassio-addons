## 3.2.1.3 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 3.2.1.2 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 3.2.1.1 (2026-12-21)

- Fix the container console failing with "websocket upgrade request has no Origin header": without `ssl`, nginx no longer removes the browser's `Origin` header before it reaches Portainer (#3386)

## 3.2.1 (2026-12-19)
- Update to latest version from portainer/portainer-ee
 
## 3.2.0 (2026-12-10)
- Update to latest version from portainer/portainer-ee
 
## 3.1.0.1 (2026-12-04)

- Set `CSRF_ALLOW_NO_ORIGIN=1` by default, so Portainer no longer answers "Forbidden" to logged-in requests that carry neither an `Origin` nor a `Sec-Fetch-Site` header. This relaxes Portainer's CSRF protection for such requests; add `CSRF_ALLOW_NO_ORIGIN` with value `0` to `env_vars` to restore it

## 3.1.0 (2026-11-21)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from portainer/portainer-ee
## 3.0.1.1 (2026-11-17)

- Security: warn in the startup log and README while `password` is still the shipped default. No default changed.

 
## 3.0.1 (2026-11-06)
- Update to latest version from portainer/portainer-ee
 
## 3.0.0 (2026-10-31)
- Update to latest version from portainer/portainer-ee
## 2.45.3 (2026-10-28)

- Update to Portainer EE 2.45.3, and return to the real Portainer version number for the app version
- Version 2026.10.27 wrongly shipped the `alpine` tag instead of a release; the updater now only follows numeric Portainer releases
- If you have version 2026.10.27 or 2026.10.28 installed, Home Assistant sees 2.45.3 as older and will not offer this update. Uninstalling deletes the Portainer database, so first export it from Portainer itself (Settings > Back up Portainer > Download backup file), then uninstall and reinstall the app, and choose "Restore Portainer from backup" on its first-start screen. Restoring a Home Assistant backup instead would bring back version 2026.10.28
## 2026.10.27 (2026-10-27)
- Update to latest version from portainer/portainer-ee
- Upstream tag : alpine
- Migrate legacy add-on configuration map names to current app configuration terminology.
## 2026.08.01 (2026-08-01)

- Version renamed from `sts`, which Home Assistant could not order and therefore could not reliably offer as an update: the previous version held no number that could order it, so the date of this change is used. The addon itself and the upstream version it tracks are unchanged

 
## sts (2026-08-01)
- Update to latest version from portainer/portainer-ee
## 2.43.0 (2026-07-27)
- Initial release: Portainer Business Edition add-on, based on the Portainer (CE) add-on (#873)
- Ships the `portainer/portainer-ee` binary and web assets; enter a free Business Edition license key in the web UI to unlock BE features (changelog: https://github.com/portainer/portainer/releases)
