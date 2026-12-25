## 1.3.0.2 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 1.3.0.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 1.3.0 (2026-12-19)
- Update to latest version from degoog-org/degoog (changelog : https://github.com/degoog-org/degoog/releases)
 
## 1.2.0 (2026-11-17)
- Update to latest version from degoog-org/degoog (changelog : https://github.com/degoog-org/degoog/releases)
 
## 1.1.1 (2026-10-27)
- Update to latest version from degoog-org/degoog (changelog : https://github.com/degoog-org/degoog/releases)
## 1.1.0 (2026-10-13)
- Initial release, based on upstream degoog-org/degoog 1.1.0 (changelog : https://github.com/degoog-org/degoog/releases)
- Home Assistant ingress support, and direct access on port 4444, through a bundled nginx reverse proxy
