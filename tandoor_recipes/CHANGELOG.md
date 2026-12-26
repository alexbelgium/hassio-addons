 
## 2.7.12 (2026-12-26)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
## 2.7.9.3 (2026-12-22)

- Security: the default `SECRET_KEY` is public. If you did not change it, the add-on now creates a random one. **You will have to sign in again once**
- Fix: the AI features returned an error when `AI_RATELIMIT` was empty

## 2.7.9.2 (2026-12-16)
- Fix start failing with `Couldn't load manifest 'staticfiles.json'`: the static files manifest, rebuilt at every start, is now removed first so an empty or corrupt copy can no longer block it (#3371)

## 2.7.9.1 (2026-12-13)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-tandoor-recipes`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 2.7.9 (2026-12-05)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.7.8 (2026-11-28)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.7.6 (2026-11-21)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
## 2.7.3.1 (2026-11-17)

- SECRET_KEY, AI_API_KEY and POSTGRES_PASSWORD are no longer printed in the startup log

## 2.7.3 (2026-11-16)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.7.2 (2026-10-27)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.7.1 (2026-10-24)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.6.15 (2026-09-12)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.6.13 (2026-07-13)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.6.12 (2026-07-04)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
 
## 2.6.11 (2026-06-23)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.6.9 (2026-04-23)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.6.5 (2026-04-11)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.6.4 (2026-04-04)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.6.1 (2026-03-28)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.5.3 (2026-02-21)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.5.1 (2026-02-14)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
## 2.4.2-2 (04-02-2026)
- Minor bugs fixed

## 2.4.2 (2026-02-04)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.4.1 (2026-01-30)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.3.6 (2025-11-29)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.3.5 (2025-11-22)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "2.3.3" (2025-10-18)
- Minor bugs fixed

## 2.3.3 (2025-10-18)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.3.1 (2025-10-11)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.2.7 (2025-09-27)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.2.3 (2025-09-20)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.2.0 (2025-09-13)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
## 2.1.0-5 (2025-09-10)
- Minor bugs fixed
## 2.1.0-4 (2025-09-10)
- Minor bugs fixed
## 2.1.0-2 (2025-09-10)
- Minor bugs fixed

## 2.1.0 (2025-09-06)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.0.3 (2025-08-30)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.0.2 (2025-08-23)
- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)
## 2.0.1-3 (2025-08-09)
- Minor bugs fixed
## 2.0.1-2 (2025-08-08)
- Minor bugs fixed
## 2.0.1 (2025-08-02)

- WARNING : major update, prepare your backup
- Update to latest version from TandoorRecipes/recipes (integrated nginx, removed armv7)

## 1.5.35 (2025-06-28)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.34 (2025-06-07)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.0.0 (2025-05-24)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 2.0.0 (2025-05-17)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.34 (2025-03-29)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.33 (2025-03-22)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.32 (2025-03-15)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.31 (2025-02-08)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.30 (2025-01-25)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.27 (2025-01-11)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.26 (2025-01-04)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.24 (2024-11-30)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.22 (2024-11-16)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.20 (2024-10-12)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.19 (2024-08-24)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.18 (2024-07-13)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.17 (2024-04-13)

- Update to latest version from TandoorRecipes/recipes (changelog : https://github.com/TandoorRecipes/recipes/releases)

## 1.5.15 (2024-03-23)

- Update to latest version from TandoorRecipes/recipes

## 1.5.14 (2024-03-09)

- Update to latest version from TandoorRecipes/recipes

## 1.5.13 (2024-02-17)

- Update to latest version from TandoorRecipes/recipes

## 1.5.12 (2024-02-03)

- Update to latest version from TandoorRecipes/recipes
- Removed custom nginx (https://github.com/alexbelgium/hassio-addons/issues/1207)

## 1.5.11 (2024-01-20)

- Update to latest version from TandoorRecipes/recipes

## 1.5.10 (2023-12-09)

- Update to latest version from TandoorRecipes/recipes

## 1.5.9 (2023-12-02)

- Update to latest version from TandoorRecipes/recipes

## 1.5.6-reverted (2023-10-17)

- Minor bugs fixed

## 1.5.6 (2023-09-02)

- Update to latest version from TandoorRecipes/recipes

## 1.5.5 (2023-08-19)

- Update to latest version from TandoorRecipes/recipes

## 1.5.4 (2023-07-08)

- Update to latest version from TandoorRecipes/recipes

## 1.5.3 (2023-07-01)

- Update to latest version from TandoorRecipes/recipes

## 1.5.1 (2023-06-24)

- Update to latest version from TandoorRecipes/recipes

## 1.4.12-4 (2023-06-23)

- Minor bugs fixed
- Feat : allow mapping to /share and /media

## 1.4.12-3 (2023-06-23)

- Minor bugs fixed
- Feat : new option externalfiles_folder added to customize folder mapping

## 1.4.12-2 (2023-06-09)

- Minor bugs fixed

## 1.4.13 (2023-06-02)

- add configuration option to disable debug mode.
- add local storage folder for external recipe files that should map in to tandoor

## 1.4.12 (2023-05-27)

- Update to latest version from TandoorRecipes/recipes

## 1.4.10 (2023-05-19)

- Update to latest version from TandoorRecipes/recipes

## 1.4.9 (2023-04-29)

- Update to latest version from TandoorRecipes/recipes

## 1.4.8 (2023-03-18)

- Update to latest version from TandoorRecipes/recipes

## 1.4.7 (2023-02-19)

- Update to latest version from TandoorRecipes/recipes

## 1.4.6 (2023-02-04)

- Update to latest version from TandoorRecipes/recipes
- Ingress removed
- Readd Ingress feature
- WARNING : update to supervisor 2022.11 before installing

## 1.4.5 (2022-11-11)

- Update to latest version from TandoorRecipes/recipes
- Ingress broken due to "spaces" feature, dev ongoing

## 1.4.4 (2022-10-01)

- Update to latest version from TandoorRecipes/recipes

## 1.4.3 (2022-09-28)

- Update to latest version from TandoorRecipes/recipes

## 1.4.2 (2022-09-24)

- Update to latest version from TandoorRecipes/recipes

## 1.4.1 (2022-09-22)

- Update to latest version from TandoorRecipes/recipes
- Allow nabucasa url
- Ingress addition

## 1.3.3 (2022-08-04)

- Update to latest version from TandoorRecipes/recipes
- Align armv7 with latest

## 1.3.2 (2022-07-14)

- Update to latest version from TandoorRecipes/recipes

## 1.3.0 (2022-07-09)

- Update to latest version from TandoorRecipes/recipes

## 1.2.7 (2022-05-26)

- Update to latest version from TandoorRecipes/recipes

## 1.2.6 (2022-05-19)

- Update to latest version from TandoorRecipes/recipes

## 1.2.5 (2022-05-12)

- Update to latest version from TandoorRecipes/recipes

## 1.2.4 (2022-05-07)

- Update to latest version from TandoorRecipes/recipes

## 1.2.3 (2022-05-05)

- Update to latest version from TandoorRecipes/recipes

## 1.2.1 (2022-05-01)

- Update to latest version from TandoorRecipes/recipes

## 1.2.0 (2022-05-01)

- Update to latest version from TandoorRecipes/recipes
- Add codenotary sign

## 1.1.4 (2022-03-17)

- Update to latest version from TandoorRecipes/recipes

## 1.1.2 (2022-03-05)

- Update to latest version from TandoorRecipes/recipes

## 1.1.1 (2022-03-03)

- Update to latest version from TandoorRecipes/recipes

## 1.0.8 (2022-02-08)

- Update to latest version from TandoorRecipes/recipes

## 1.0.7 (2022-02-07)

- Update to latest version from TandoorRecipes/recipes

## 1.0.6 (2022-02-04)

- Update to latest version from TandoorRecipes/recipes

## 1.0.5.2 (2022-01-25)

- Update to latest version from TandoorRecipes/recipes

## 1.0.5 (2022-01-24)

- Update to latest version from TandoorRecipes/recipes

## 1.0.4.1 (2022-01-18)

- Update to latest version from TandoorRecipes/recipes

## 1.0.4 (2022-01-12)

- Update to latest version from TandoorRecipes/recipes
- Initial build
