## 2026.10.31.1 (2026-12-22)

- Fix: the health check tested the wrong port, so the add-on was always shown as unhealthy, and could be restarted again and again if its watchdog was on

## 2026.10.31 (31-10-2026)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Security: upgrade the PHP packages to the Debian-patched release at build time (the build fails if php8.2-fpm is still below 8.2.35), fixing CVE-2026-109618 (out-of-memory leading to remote code execution) and CVE-2026-109619 (use-after-free leading to remote code execution), which affect PHP 8.2 below 8.2.35. Reported and documented by rdz-oss in [BattyBirdNET-Pi discussion #150](https://github.com/rdz-oss/BattyBirdNET-Pi/discussions/150). Update and restart the add-on to get the fixed image

- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Migrate legacy add-on configuration map names to current app configuration terminology.
## 2026.02.28 (28-02-2026)
- Minor bugs fixed
## 2026.02.25-2 (25-02-2026)
- Minor bugs fixed
## 2026.02.25 (25-02-2026)
- Fix FLAC for birdweather
- Implement max species to save disk space
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 2025.06.06 (2025-06-03)
- Minor bugs fixed
## 2025.06.05 (2025-06-03)
- Minor bugs fixed
## 2025.06.04 (2025-06-02)
- Minor bugs fixed
## 2025.06.02 (2025-06-02)
- Minor bugs fixed
## 2025.04.18 (2025-04-29)
- Minor bugs fixed
## 2025.04.17 (2025-04-29)
- Minor bugs fixed
## 2025.04.16 (2025-04-28)
- Minor bugs fixed
## 2025.04.15 (2025-04-28)
- Major refactor : based now on BirdNET-Pi. Please backup before update

## 2025.04.11 (2025-04-19)
- Minor bugs fixed
## 2025.04.10 (2025-04-14)
- Minor bugs fixed
## 2025.04.09 (2025-04-11)
- Minor bugs fixed
## 2025.04.08 (2025-04-11)
- Minor bugs fixed
## 2025.04.04 (2025-04-11)
- Minor bugs fixed
## 2025.04.02 (2025-04-11)
- Activate NO_NOISE_MODEL option to use the high fidelity models

## 2025.03.07 (2025-03-27)
- Minor bugs fixed
## 2025.03.06 (2025-03-26)
- Minor bugs fixed
## 2025.03.05 (2025-03-25)
- Minor bugs fixed
## 2025.03.03 (2025-03-25)
- Minor bugs fixed
## 2025.03.02 (2025-03-24)
- Minor bugs fixed
## 2025.03.01 (2025-03-24)
- Minor bugs fixed
## 0.103 (2025-03-21)
- Minor bugs fixed
## 0.102 (2025-03-21)
- Minor bugs fixed

## 0.1 (2024-07-27)
- Initial build
