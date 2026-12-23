## 6.3.3.1 (2026-12-22)

- Fix: the health check tested a port that is not used inside the container, so the add-on was always shown as unhealthy, and could be restarted again and again if its watchdog was on

## 6.3.3 (2026-12-19)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)
 
## 6.3.2 (2026-12-10)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)
 
## 6.3.1 (2026-10-24)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 6.3.0 (2026-09-12)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 6.2.1 (2026-08-15)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)
 
## 6.2.0 (2026-07-25)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)

## 6.1.0 (2026-04-23)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)

## 6.0.2 (2026-04-18)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)

## 5.5.1 (2026-01-12)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)

## 5.5.0 (2026-01-03)
- Update to latest version from linuxserver/docker-librespeed (changelog : https://github.com/linuxserver/docker-librespeed/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 5.4.1b (2025-04-03)

- Fix default PGID
- Fix ingress port

## 5.4.1a (2025-04-03)

- Fix ingress
- Add config for IPINFO_APIKEY
- Add descriptions for configs

## 5.4.1 (2025-04-02)

- Initial release
