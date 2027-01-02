 
## 5.2.1 (2027-01-02)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
## 5.2.0.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 5.2.0 (2026-12-19)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 5.1.3 (2026-09-12)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 5.1.2 (2026-08-29)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
 
## 5.1.1.3 (2026-08-25)
- Fixed ingress returning `403 External internet access denied` when Home Assistant is reached from outside the local network. SABnzbd's `verify_xff_header` option, which is on by default, refuses any request whose `X-Forwarded-For` chain contains a non-local address, so the proxy no longer forwards that header.

## 5.1.1.2 (2026-08-25)
- Ingress is now enabled: the WebUI opens directly in the Home Assistant sidebar, and the "Open Web UI" button now goes there. Access by ip:port is unchanged, but has to be typed rather than clicked, as Home Assistant does not allow an add-on to offer both.
- Note for users who set a "Host verification" whitelist in SABnzbd: ingress sends `Host: 127.0.0.1:8080` upstream, because SABnzbd rejects any Host that is not an IP literal. That whitelist therefore no longer filters the ingress route, which is gated by Home Assistant authentication instead. Direct ip:port access is unchanged and still filtered.

## 5.1.1 (2026-08-22)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
 
## 5.1.0 (2026-08-13)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
 
## 5.0.4 (2026-06-11)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 5.0.3 (2026-05-16)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 5.0.1 (2026-05-02)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "4.5.5" (2025-10-25)
- Minor bugs fixed

## 4.5.5 (2025-10-25)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.5.3 (2025-08-30)
- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)
## 4.5.2 (2025-07-12)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.5.1 (2025-04-12)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.5.0 (2025-04-05)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.4.1-2 (2025-02-10)

- New config logic, files migrated to /app_configs/xxx-sabnzbd

## 4.4.1 (2024-12-21)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.4.0 (2024-12-14)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.3.3 (2024-08-24)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.3.2 (2024-06-01)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.3.1 (2024-05-11)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.3.0 (2024-05-04)

- Update to latest version from linuxserver/docker-sabnzbd (changelog : https://github.com/linuxserver/docker-sabnzbd/releases)

## 4.2.3 (2024-03-16)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.2.2 (2024-02-03)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.2.1 (2024-01-06)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.1.0 (2023-09-30)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3 (2023-08-26)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls123 (2023-08-26)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls122 (2023-08-19)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls120 (2023-08-12)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls119 (2023-08-05)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls118 (2023-07-29)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls117 (2023-07-22)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.3-ls116 (2023-07-15)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.2-ls115 (2023-07-08)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.2-ls114 (2023-07-01)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.2-ls113 (2023-06-24)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.2-ls112 (2023-06-17)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.2-ls111 (2023-06-10)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.1-ls110 (2023-06-03)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.1-ls109 (2023-05-27)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.1-ls108 (2023-05-19)

- Update to latest version from linuxserver/docker-sabnzbd
- armv7 support removed

## 4.0.1-ls106 (2023-05-13)

- Update to latest version from linuxserver/docker-sabnzbd
- Feat : cifsdomain added

## 4.0.1-ls105 (2023-05-06)

- Update to latest version from linuxserver/docker-sabnzbd

## 4.0.0-ls104 (2023-04-29)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls102 (2023-04-21)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls101 (2023-04-08)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls100 (2023-03-31)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls99 (2023-03-25)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls98 (2023-03-24)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls97 (2023-03-18)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls95 (2023-03-11)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls93 (2023-03-04)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls92 (2023-02-25)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls91 (2023-02-19)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.2-ls90 (2023-02-11)

- Update to latest version from linuxserver/docker-sabnzbd

## 3.7.1-ls89 (2023-02-04)

- Update to latest version from linuxserver/docker-sabnzbd
- Initial release (latest builds)
