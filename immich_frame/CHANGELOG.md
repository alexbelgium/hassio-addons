## 1.0.41.0 (2026-12-25)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
- Adds support for Immich v4, which is now the only version ImmichFrame officially supports. The slideshow still worked in our tests with Immich 3.4.3, but the log then shows a critical message asking to update Immich

## 1.0.40.0 (2026-11-16)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
- Fix: the healthcheck probed the wrong port and could never report a failure
 
## 1.0.39.0 (2026-10-10)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.

## 1.0.38.0-1 (2026-09-20)
- Fix add-on option changes being ignored by ImmichFrame 1.0.38's new settings database.
- Add an optional admin password setting for ImmichFrame's new `/admin` page.
 
## 1.0.38.0 (2026-09-19)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 1.0.37.0 (2026-07-22)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
 
## 1.0.34.0 (2026-07-04)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)

## 1.0.33.0 (2026-04-11)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
## 1.0.32.0-4 (17-03-2026)
- Fix: env_vars now properly written to Settings.yaml instead of only environment variables
- Added General config options to addon UI (Interval, ShowClock, PhotoDateFormat, Style, Layout, etc.)
- Added per-Account config options to addon UI (Albums, People, ShowFavorites, ShowMemories, etc.)
- env_vars are automatically classified as General or Account settings in Settings.yaml
- Full backward compatibility: existing env_vars configurations continue to work

## 1.0.32.0-3 (16-03-2026)
- Minor bugs fixed

## 1.0.32.0-2 (2026-03-16)
- Added multi-account support: configure multiple Immich accounts via the `Accounts` option in the addon configuration
- `ApiKey` and `ImmichServerUrl` are now optional when using the `Accounts` list
- Settings.yaml is now auto-generated from addon options for reliable multi-account configuration

## 1.0.32.0 (2026-03-07)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)

## 1.0.31.0 (2026-01-21)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)

## 1.0.30.0 (2025-12-13)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "1.0.29.0" (2025-10-18)
- Minor bugs fixed

## 1.0.29.0 (2025-10-18)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)

## 1.0.28.0 (2025-07-18)
- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)
## 1.0.27.2 (2025-06-28)

- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)

## 1.0.27.1 (2025-06-21)

- Update to latest version from immichFrame/ImmichFrame (changelog : https://github.com/immichFrame/ImmichFrame/releases)

## 1.0.26.2-3 (2025-06-08)

- Minor bugs fixed

## 1.0.26.2-2 (2025-06-01)

- First build
