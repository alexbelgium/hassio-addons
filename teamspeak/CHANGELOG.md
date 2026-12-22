## 3.13.6.9 (2026-12-22)

- Fix: the first start of a new installation stopped with `attempt to write a readonly database` (#1918)
- The amd64 image can be built again: Debian 10 packages come from the archive server
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

## 3.13.6-9 (2025-11-18)
- Added `env_vars` option to allow passing custom environment variables from the add-on configuration.

- WARNING : update to supervisor 2022.11 before installing
- Allow persistence on arm devices
- Add codenotary sign
- New standardized logic for Dockerfile build and packages installation

## debian (2021-12-04)

- Update to latest version from mbentley/teamspeak
- Initial release
