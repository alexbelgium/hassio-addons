 
## 2.9.2 (2027-01-02)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.9.1 (2026-12-26)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
## 2.8.7.2 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 2.8.7.1 (2026-12-22)
- Fix: Codex did not start, because its program moved to another folder in the upstream image
- Fix: saving anything through ingress after logging in was refused (403, "Origin checking failed"). Codex now sees the address of Home Assistant that the browser uses, and `csrf_allowed` works again
- The base image now comes from ghcr.io, since upstream deprecated the Docker Hub one
- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

## 2.8.7 (2026-12-19)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.8.5 (2026-12-10)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.8.3 (2026-12-05)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.8.2 (2026-11-28)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.7.1 (2026-11-21)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.6.0 (2026-11-07)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.5.7 (2026-10-28)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.5.6 (2026-10-24)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.5.4 (2026-10-10)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.5.1 (2026-10-03)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.4.3 (2026-09-24)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 2.3.3 (2026-09-19)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.3.0 (2026-09-12)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 2.2.11 (2026-08-29)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.2.8 (2026-08-22)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.2.6 (2026-08-08)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.2.5 (2026-08-02)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.2.4 (2026-08-01)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.2.2 (2026-07-25)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.2.0 (2026-07-16)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.1.2 (2026-07-11)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.1.0 (2026-07-04)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.0.3 (2026-06-23)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 2.0.0 (2026-06-20)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
 
## 1.12.8 (2026-06-17)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.12.7 (2026-05-30)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.12.6 (2026-05-23)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.12.5 (2026-05-22)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.12.4 (2026-05-16)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.11.4 (2026-05-09)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.10.14 (2026-05-02)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.10.12 (2026-04-25)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.10.11 (2026-04-18)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.10.9 (2026-04-11)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.10.4 (2026-04-06)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.24 (2026-03-14)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.23 (2026-03-07)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.21 (2026-02-28)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.18 (2026-02-23)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.16 (2026-02-04)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.15 (2026-02-01)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.14 (2026-01-31)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.13 (2026-01-30)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.7 (2026-01-24)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.6 (2026-01-21)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.9.1 (2026-01-13)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.22 (2025-12-13)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.19 (2025-11-29)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "1.8.16" (2025-10-25)
- Minor bugs fixed

## 1.8.16 (2025-10-25)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.14 (2025-09-13)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.13 (2025-09-06)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.12 (2025-08-30)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.11 (2025-08-09)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.6 (2025-08-01)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.5 (2025-07-26)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.8.4 (2025-07-25)
- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)
## 1.7.14 (2025-06-28)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.13 (2025-06-21)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.12 (2025-04-12)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.11 (2025-03-08)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.10 (2024-11-23)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.8 (2024-11-16)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.5 (2024-11-02)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.3 (2024-10-26)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.2 (2024-10-19)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.1 (2024-10-12)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.7.0 (2024-10-05)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.19 (2024-09-14)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.17 (2024-08-10)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.16 (2024-08-03)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.15 (2024-07-24)

- Minor bugs fixed

## 1.6.9 (2024-07-20)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.8 (2024-07-13)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.3 (2024-06-29)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.2 (2024-06-22)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.6.0 (2024-06-15)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.5.19 (2024-05-25)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.5.17 (2024-04-27)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.5.15 (2024-04-13)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.5.13 (2024-04-06)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.5.12 (2024-03-30)

- Update to latest version from ajslater/codex (changelog : https://github.com/ajslater/codex/releases)

## 1.5.5 (2024-03-23)

- Update to latest version from ajslater/codex

## 0.1 (2024-03-08)

- Minor bugs fixed

## 1.4.3-5 (2024-03-06)

- New addon
