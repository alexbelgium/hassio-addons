## 1.30.3.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 1.30.3 (2026-12-10)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.30.2.1 (2026-12-03)
- Fix the web UI not loading through ingress since Home Assistant 2026.12: nginx now drops the new X-Forwarded-Prefix header, which made Komga build its asset urls without the /komga path (thanks @lolimanko, #3322)
 
## 1.30.2 (2026-11-28)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.30.1 (2026-11-10)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.30.0 (2026-11-06)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.29.2 (2026-10-28)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.29.1 (2026-10-16)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.28.1 (2026-10-03)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
 
## 1.27.1 (2026-09-24)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 1.27.0 (2026-09-19)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
## 1.26.3.1 (19-08-2026)

- Fix : tapping `Read` in the Home Assistant companion app opened the reader in an external browser, which carries no ingress session cookie, so Home Assistant answered `401 Unauthorized` before Komga was reached ([#2994](https://github.com/alexbelgium/hassio-addons/issues/2994)). Komga opens the reader with `window.open(url, '_blank')` ; nginx now injects a script that turns that popup into a navigation of the ingress panel itself. Only http(s) urls below Komga's own base path are affected, so the OAuth2 login popup and links out of Komga keep their own window

## 1.26.3 (2026-08-13)
- Update to latest version from gotson/komga (changelog : https://github.com/gotson/komga/releases)
## 1.26.1.4 (12-08-2026)
- Minor bugs fixed
## 1.26.1.3 (2026-08-12)

- Fix : 401 errors after a successful login through ingress. Komga scopes its session cookies to its servlet context path (`Path=/komga`), which the browser never sends back from the ingress url, so every request after the login was anonymous. Nginx now rewrites the cookie path onto the ingress entry

## 1.26.1.2 (2026-08-12)

- Fix : local disks (`localdisks`) and SMB shares failed to mount with `cannot mount /dev/sdX read-only`. Without an `apparmor.txt` the add-on ran under Docker's default AppArmor profile, which denies `mount` and raw block device access. Ships the same profile as the other add-ons that mount disks

## 1.26.1.1 (2026-08-11)

- Bound the nginx readiness probes (`--connect-timeout` / `--max-time`) so a stalled connection cannot hang the wait, and log a warning when Komga has not answered within 15 minutes

## 1.26.1 (2026-08-11)

- Initial release, based on gotson/komga ([changelog](https://github.com/gotson/komga/releases))
- Ingress support : Komga is served on the `/komga` servlet context path, nginx prefixes it back with the ingress entry
- Supports local disks and SMB network shares for libraries (`localdisks` / `networkdisks` options)
- Supports extra environment variables via the `env_vars` option, see the [documentation](https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2)
