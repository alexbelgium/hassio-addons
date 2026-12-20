 
## 0.3.1.2 (2026-12-20)
- Fix startup: since 0.2.4 the app runs ssenart/gazpar2mqtt, but the add-on still launched the old `/app/gazpar2mqtt.py`, which does not exist. It now starts `python3 -m gazpar2mqtt` with the image's configuration and secrets templates, filled from environment variables (`GRDF_USERNAME`, `GRDF_PASSWORD`, `GRDF_PCE_IDENTIFIER`, MQTT from autodiscovery). Your own `configuration.yaml` and `secrets.yaml` next to the `CONFIG_LOCATION` file are used instead when present
- MQTT autodiscovery: values with special characters are now passed unchanged, and the MQTT password is no longer printed in the log

## 0.3.1.1 (2026-12-13)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-gazpar2mqtt`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 0.3.1 (2026-11-14)
- Update to latest version from ssenart/gazpar2mqtt
 
## 0.2.6.3 (2026-10-27)
- Update to latest version from ssenart/gazpar2mqtt
- Upstream tag : 0.2.6a3
 
## 0.2.6.2 (2026-10-16)
- Update to latest version from ssenart/gazpar2mqtt
- Upstream tag : 0.2.6a2

## 0.2.5.1 (2026-10-10)
- Fix build: drop the stray version string the updater had written into `PACKAGES`, which made the build try to install a package named after the upstream version
## 0.2.5 (2026-03-28)
- Update to latest version from ssenart/gazpar2mqtt
## 0.2.4 (2025-12-24)
- Update to latest version from ssenart/gazpar2mqtt

## 0.8.2 (2025-12-24)
- Update to latest version from yukulehe/gazpar2mqtt

##  (2025-12-23)
- Update to latest version from yukulehe/gazpar2mqtt
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

- WARNING : update to supervisor 2022.11 before installing

## 0.8.2 (2022-07-17)

- Update to latest version from yukulehe/gazpar2mqtt
- Add codenotary sign
- New logic for non HAos systems

## 0.8.1 (2022-01-20)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.8.0 (2022-01-19)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.7.0 (2022-01-06)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.6.7 (2022-01-06)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.6.6 (2022-01-04)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.6.5 (2021-12-29)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.6.4 (2021-12-28)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.6.3 (2021-12-24)

- Update to latest version from yukulehe/gazpar2mqtt
- Add verbose mode : disabling it removes messages

## 0.6.2 (2021-12-18)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.6.1 (2021-12-14)

- Update to latest version from yukulehe/gazpar2mqtt
- New standardized logic for Dockerfile build and packages installation

## 0.6 (2021-12-11)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.5.3 (2021-12-07)

- Update to latest version from yukulehe/gazpar2mqtt
- mqtt autodiscover added
- allow !secrets in config.yaml (see Home Assistant documentation)

## 0.5.2 (2021-12-03)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.5.1 (2021-12-02)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.5 (2021-11-30)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.5 (2021-11-23)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.5-dev (2021-11-23)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.4-dev (2021-11-20)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.3 (2021-11-20)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.2-dev (2021-11-18)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.1 (2021-11-17)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4.1-dev (2021-11-17)

- Update to latest version from yukulehe/gazpar2mqtt

## 0.4-dev (2021-11-16)

- Update to latest version from yukulehe/gazpar2mqtt
- Initial build
