## 3.3.5.1 (2026-11-29)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Add Home Assistant ingress for the management interface. Ports 80, 443 and 8000 are unchanged, but the add-on's "Open Web UI" button now opens the ingress panel.
- Support both the current python entrypoint and the go entrypoint that upstream ships after v3.3.5.
- Add an icon and a logo.

## 3.3.5 (2026-11-14)
- Update to latest version from tobychui/zoraxy (changelog : https://github.com/tobychui/zoraxy/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 3.3.4 (2026-08-29)
- Update to latest version from tobychui/zoraxy (changelog : https://github.com/tobychui/zoraxy/releases)
## 3.3.3.1 (29-08-2026)
- Fix build failure against the current upstream image: since v3.3.4 the upstream
  build deletes /sbin/apk, so the shared module and package scripts had no package
  manager and failed with "apt-get: not found / apk: not found" (exit 127). The
  statically-linked apk binary is now restored from a build stage.

## 3.3.3 (2026-06-19)
- Initial release
- Zoraxy reverse proxy with web management UI (port 8000) for Home Assistant
- Persistent configuration stored in the add-on config directory (/config)
- Options exposed: NOAUTH, ZEROTIER, FASTGEOIP, MDNS, plus env_vars passthrough
- ZeroTier mode supported via the NET_ADMIN capability and /dev/net/tun device
- Based on upstream tobychui/zoraxy (https://github.com/tobychui/zoraxy/releases)
