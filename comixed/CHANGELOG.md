## 1.4.1.1 (2026-12-23)

- Lower memory use: Java uses its serial garbage collector (about 220 MB less at idle). To go back, set `JAVA_TOOL_OPTIONS` to `-XX:+UseG1GC` in `env_vars`

## 1.4.1 (2026-12-22)

- BREAKING CHANGE: ComiXed goes from 1.6.9 to 4.0.1, which cannot open the old database. The add-on starts with an empty library: create an admin account, then import your comics again. The comic files are not changed, and the old database is kept as `database/comixed.mv.db.1.6` in the add-on config folder. Make a backup first if you may want to go back
- Java now comes from the ComiXed image, as ComiXed 4 needs a newer version than the add-on had
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Migrate legacy add-on configuration map names to current app configuration terminology.
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 1.3 (2024-03-11)

- Minor bugs fixed
## 1.1 (2024-03-09)

- Minor bugs fixed
## 1.0 (2024-03-09)

- Minor bugs fixed

## (2024-03-09)

- Update to latest version from comixed/comixed
## 1.4.3-5 (2024-03-06)

- New addon
