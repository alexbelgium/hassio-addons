 
## 3.7.28 (2027-01-02)
- Update to latest version from linuxserver/docker-joplin (changelog : https://github.com/linuxserver/docker-joplin/releases)
 
## 3.7.27 (2026-12-26)
- Update to latest version from linuxserver/docker-joplin (changelog : https://github.com/linuxserver/docker-joplin/releases)
## 3.7.24.1 (2026-12-11)
- Support both legacy nginx and native Selkies 2.3+ upstream images. Use ingress on HTTP 3000, preserve direct ports and custom TLS, and seed missing application autostart before native WM startup without replacing user files (#3349). PASSWORD also protects ingress on the shared HTTP listener.

 
## 3.7.24 (2026-11-21)
- Update to latest version from linuxserver/docker-joplin (changelog : https://github.com/linuxserver/docker-joplin/releases)
 
## 3.7.22 (2026-10-31)
- Update to latest version from linuxserver/docker-joplin (changelog : https://github.com/linuxserver/docker-joplin/releases)

## 3.7.21.1 (2026-10-11)
- Fix Joplin not opening ("An error occurred: Unknown flag: --disable-dev-shm-usage"): Joplin only accepts its own list of command-line flags, so the extra Chromium flag added in 3.7.21 is removed

## 3.7.21 (2026-10-11)
- Initial release: Joplin desktop streamed to the browser with Selkies, based on linuxserver/docker-joplin (amd64 only, as Joplin publishes no Linux arm64 build)
- Shares the Selkies startup scripts with the webtop and claude_desktop add-ons (data location, GPU permissions, ingress, SSL)
- Own SSL certificates (`use_own_certs`) now also apply when `data_location` is changed: the shared `90-ssl.sh` replaces whatever certificate path nginx holds instead of a fixed `/config/data/ssl/...` string, and warns instead of reporting success when it cannot
