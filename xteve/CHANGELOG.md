## 2.5.3.7 (2026-12-22)

- Fix: the `env_vars` option and custom scripts had no effect. **If you had set some, they now apply**

## 2.5.3.6 (2026-12-19)
- Removed the copy from `/homeassistant/addons_config/xteve` added in 2.5.3.5: this image starts xTeVe directly and never ran it. xTeVe's settings stay in the app's internal storage as before; the Home Assistant config folder stays mounted read-only (#3328)

## 2.5.3.5 (2026-12-11)
- ⚠ `config.yaml` and the custom script moved from `/homeassistant/addons_config/xteve` and `/homeassistant/addons_autoscripts` to this app's own config folder (`/app_configs/xxx-xteve`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)

- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

## 2.5.3-4 (2025-11-18)
- Minor bugs fixed
## 2.5.3-3 (2025-11-18)
- Added `env_vars` option to allow passing custom environment variables from the add-on configuration.

- WARNING : update to supervisor 2022.11 before installing

## 2.5.3 (2022-10-22)

- Update to latest version from SenexCrenshaw/xTeVe

## 2.5.2 (2022-09-01)

- Update to latest version from SenexCrenshaw/xTeVe

## 2.5.1 (2022-08-26)

- Update to latest version from SenexCrenshaw/xTeVe
- BREAKING CHANGE, please backup

## 2.5.0.0 (2022-06-06)

- Update to latest version from scp002/xteve
- Add codenotary sign
- New standardized logic for Dockerfile build and packages installation

## 2.2.0.200 (2021-09-29)

- Update to latest version from xteve-project/xTeVe
- Allow persistence
- Initial release
