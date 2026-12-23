## 2.8.12.1 (2026-12-23)

- Fix: the add-on now really contains BentoPDF 2.8.12. Since 2.8.10 only the version number changed, and the app stayed at 2.8.8
- Fix: opening `http://<your-ip>:8080` in a browser downloaded a 2-byte file. It now opens the app on port 8443

## 2.8.12 (2026-11-21)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from alam00000/bentopdf (changelog : https://github.com/alam00000/bentopdf/releases)
 
## 2.8.11 (2026-11-06)
- Update to latest version from alam00000/bentopdf (changelog : https://github.com/alam00000/bentopdf/releases)
 
## 2.8.10 (2026-10-24)
- Update to latest version from alam00000/bentopdf (changelog : https://github.com/alam00000/bentopdf/releases)
## 2.8.8.1 (18-10-2026)

- Added `ssl`, `certfile` and `keyfile` options: when `ssl` is true, port 8443 serves your own certificate from `/ssl` (e.g. Let's Encrypt) instead of the self-signed one. Off by default, so nothing changes unless you enable it (#3126)
- Replaced the obsolete Supervisor `watchdog` with a Docker `HEALTHCHECK` on the same endpoint. Also dropped `stage` and `startup`, which were set to their default values (add-on linter)

## 2.8.8 (03-09-2026)

- Now builds upstream's Simple Mode release instead of the standard one. It leaves out the bentopdf.com marketing pages (nav bar, hero, features, FAQ, footer). Both builds carry the same 130 tool pages and the same LibreOffice WebAssembly payload, so the served payload just gets smaller: about 228 MB, down from about 258 MB.
- Breaking: you can no longer reach the marketing UI, and there is no way to bring it back.
- Upstream BentoPDF is now v2.8.8: <https://github.com/alam00000/bentopdf/releases/tag/v2.8.8>
- That includes the v2.8.7 security fixes (GHSA-wh78-rcw2-hhg9, GHSA-5xjf-rr5x-pcfj, GHSA-cx8x-7rrr-r9x8), which cover every version through v2.8.6
- Version mismatch fixed. The image built upstream 2.8.2 while reporting 2.8.4; `ARG BUILD_VERSION` now matches `version`
- Added `updater.json` so `addons_updater` now tracks upstream releases automatically

## 2.8.4 (24-04-2026)

- Minor bugs fixed

## 2.8.2 (07-04-2026)

- Minor bugs fixed

# Changelog

## 2.8.2

- Update to upstream BentoPDF v2.8.2

## 2.5.0

- Initial release of BentoPDF Home Assistant add-on
- Based on upstream BentoPDF v2.5.0
- Serves 50+ client-side PDF tools via nginx on port 8080
- Supports amd64 and aarch64
