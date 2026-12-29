 
## 5.3.2.3 (2026-12-28)

- Add `wait_for_storage` to wait for writable network folders before starting qBittorrent

## 5.3.2.2 (2026-12-28)

- Fix the VPN proxy randomly restarting while the tunnel is still up

## 5.3.2.1 (2026-12-27)

- Add `preserve_webui_security` to keep qBittorrent's Web UI security settings across restarts

## 5.3.2 (2026-12-26)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
## 5.3.1.3 (2026-12-22)

- Fix: the `qbit_manage` option never started qBit Manage. **If you had turned it on, it now runs**: check `qbit_manage/qbit_manage.yml` in the add-on config folder first. With the default file it only simulates its actions (`dry_run`)

## 5.3.1.2 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

## 5.3.1.1 (2026-12-02)

- Fix: the VPN proxy (`vpn_proxy_enabled`) refused other add-ons with `Unauthorized connection from "fd0c:ac1e:2100::..."` because they reach it over the IPv6 add-on network, which was not allowed. The IPv6 add-on network is now allowed (#3250)

## 5.3.1 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
## 5.3.0.4 (2026-11-25)

- Fix: OpenVPN exited right after connecting on IPv4-only tunnels (e.g. NordVPN) with `config["IPv6Enabled"]: unbound variable` in the `--up` script, so the external IP check failed and the add-on stopped. The IPv4/IPv6 flags are now initialised for OpenVPN as they already were for WireGuard (#3282)
- Fix: with `vpn_upnp_enabled`, the UPnP firewall rules are now removed when the VPN goes down, so a reconnect no longer keeps stale rules
- Fix: a custom script whose last line has no trailing newline is now detected and run (#3282)

## 5.3.0.3 (2026-11-17)

- VPN port forwarding: the WebUI password is no longer evaluated through eval nor written to the debug log, and the WebUI username is URL-encoded on login

## 5.3.0.2 (2026-11-16)
- New option `vpn_proxy_enabled` (default `false`): runs an HTTP proxy on port 8118 whose traffic goes through the OpenVPN or WireGuard tunnel, so Prowlarr, Sonarr, Radarr and other add-ons can search from the same VPN IP as qBittorrent (#3250). To use it: enable a VPN, set `vpn_proxy_enabled: true`, restart, then in the other add-on set an HTTP proxy with hostname `db21ed7f-qbittorrent` and port `8118` (Prowlarr/Sonarr/Radarr: `Settings > General > Proxy`). The proxy only runs while the VPN is up; otherwise the log shows `VPN proxy NOT started` and requests are refused, never sent from your real IP. See the README for details

## 5.3.0.1 (26-10-2026)
- Fix : WebUI and Ingress returned "Unauthorized" after a restart on qBittorrent 5.3.0. qBittorrent 5.3 moved its WebUI settings from `[Preferences]` to a new `[WebUI]` section, so the add-on's settings (host header validation, CSRF/clickjacking protection, username, whitelist, SSL, alternative UI) were written where they are no longer read. They are now written to `[WebUI]`

## 5.3.0 (2026-10-24)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
 
## 5.2.4 (2026-10-03)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Migrate legacy add-on configuration map names to current app configuration terminology.

## 5.2.3.3 (2026-08-13)

- Fix : with WireGuard, IPv6 traffic was silently dropped. When the WireGuard config declared an IPv6 `Address` (Mullvad, AirVPN and ProtonVPN all do), `vpn` added a default IPv6 route into the tunnel but never added `::/0` to the peer's `allowed-ips`, so WireGuard discarded every outgoing IPv6 packet. `::/0` is now allowed for IPv6 tunnels, mirroring the existing `0.0.0.0/0` handling for IPv4

## 5.2.3.2 (2026-08-12)

- Fix : ingress could fail permanently with `nginx: [emerg] invalid port in ":"`. `30-nginx.sh` pastes `bashio::addon.ip_address` and `bashio::addon.ingress_port` straight into the nginx config; when the Supervisor answers before it is ready both come back empty and the config gets `listen : default_server;`. The add-on entrypoint now waits (up to 30s, tunable with `HA_SUPERVISOR_WAIT`) for the Supervisor to report the add-on's network details before any startup script runs

## 5.2.3-1 (2026-07-09)

- Rebuild images after VueTorrent download path fix

## 5.2.3 (2026-07-08)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.2.2 (2026-06-20)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.2.1 (2026-05-30)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
## 5.2.0-18 (19-05-2026)
- Minor bugs fixed
## 5.2.0-17 (13-05-2026)
- Remove lockfile due to upstream bug https://github.com/linuxserver/docker-qbittorrent/issues/434

## 5.2.0-2 (2026-05-10)
- Fix startup loop on aarch64: drop s6-notifyoncheck wrapper so s6 supervises qbittorrent-nox directly (LSIO arm64 image has no notification-fd, causing EBADF restart loop)

## 5.2.0-1 (2026-05-10)
- Fix qbittorrent-nox path (/usr/bin → /app) after LSIO image update

## 5.2.0 (2026-05-09)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
## 5.1.4-23 (06-04-2026)
- Minor bugs fixed
## 5.1.4-22 (06-04-2026)
- Minor bugs fixed
## 5.1.4-21 (01-04-2026)
- Minor bugs fixed
## 5.1.4-20 (26-03-2026)
- If multiple openvpn configs are available and none is defined in the options, use a random one
- Add upnp for vpn

## 5.1.4-16 (16-02-2026)
- Fix interface binding when VPN is disabled, so qBittorrent can use all available interfaces instead of staying on a previous VPN interface

## 5.1.4-15 (08-02-2026)
- Support preshared keys (airvpn for example)
- Support multiple address fields

## 5.1.4-12 (08-02-2026)
- Prefer ipv4 to resolve over ipv6
- Fix ipv6 resolve address on some wireguard configurations
- Fix issues with interfaces names longer than 15 characters

## 5.1.4-9 (05-02-2026)
- Move OpenVPN/WireGuard config filename validation from schema to runtime scripts
- Validate config name only when the related VPN mode is enabled

## 5.1.4-8 (05-02-2026)
- Allow more complex vpn config names
- Rewrite the openvpn and wireguard scripts in order to make them more robust, secure, and compatible with more suppliers @litinoveweedle

## 5.1.4-6 (03-02-2026)
- Minor bugs fixed
## 5.1.4-5 (23-01-2026)
- Minor bugs fixed
## 5.1.4-4 (2025-12-30)
- Allow WireGuard to continue when src_valid_mark sysctl cannot be set on read-only hosts

## 5.1.4-3 (2025-12-22)
- Minor bugs fixed

## 5.1.4-1 (2025-12-21)
- Fix WireGuard sysctl wrapper paths to resolve #2289.

## 5.1.4 (2025-11-29)
- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)
## 5.1.2-22 (2025-11-24)
- Minor bugs fixed
## 5.1.2-21 (2025-11-24)
- Cycle through ip providers to avoid rate limiting api
- Simplify vpn leakage verification script

## 5.1.2-13 (2025-11-19)
- Add IPv4 fallback for WireGuard connections

## 5.1.2-12 (2025-11-19)
- Improve ip monitoring with wireguard

## 5.1.2-8 (2025-11-20)
- MAJOR FEAT: add WireGuard support with runtime validation and troubleshooting logs.
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 5.1.2-7 (2025-08-17)
- Minor bugs fixed
## 5.1.2-6 (2025-07-31)
- Support mounting NFS shares https://github.com/alexbelgium/hassio-addons/wiki/Mounting-remote-shares-in-Addons

## 5.1.2-2 (2025-07-12)
- Safety check : check if yify.foo found in qbittorrent.conf

## 5.1.2 (2025-07-05)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.1.1 (2025-06-28)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.1.0 (2025-05-10)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.0.4 (2025-02-21)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.0.3 (2024-12-21)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.0.2 (2024-11-23)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.0.1 (2024-11-02)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 5.0.0-3 (2024-10-13)

- Solve qbittorrent-nox error

## 5.0.0 (2024-10-05)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 4.6.7 (2024-09-21)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 4.6.6 (2024-08-24)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 4.6.5 (2024-06-01)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 4.6.4-2 (2024-04-19)

- Fix nmap bug

## 4.6.4 (2024-03-30)

- Update to latest version from linuxserver/docker-qbittorrent (changelog : https://github.com/linuxserver/docker-qbittorrent/releases)

## 4.6.3-4 (2024-01-21)

- Fix : openvpn not starting https://github.com/alexbelgium/hassio-addons/issues/1192

## 4.6.3 (2024-01-20)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.6.2_43 (2024-01-12)

- Fix : openvpn not starting https://github.com/alexbelgium/hassio-addons/issues/1175

## 4.6.2_42 (2024-01-12)

- Fix : failure to install custom webUI https://github.com/alexbelgium/hassio-addons/issues/1172 (thanks @akrigator)
- [qbit_manage] : switch to develop

## 4.6.2_40 (2023-12-31)

- Minor bugs fixed
- [qbit_manage] : corrects default yaml for the addon for url (127.0.0.1 instead of localhost ) ; username (from username in options) ; password (default is homeassistant) ; root_dir (from SavePath in options) [15f4d63](https://github.com/alexbelgium/hassio-addons/commit/15f4d632c5d6946d093e39b5d3f9bee135aadfe7)

## 4.6.2_37 (2023-12-30)

- [openvpn] Feat (potential breaking change) : previously, "auth-user-pass" fields were removed to use the addon username & password. Now, the addon will respect those fields if the file exists to allow for multiple configurations storing different credentials in local files. If the referenced file doesn't exists, or if this field is not referenced, the normal addon username & password will be used
- [openvpn] Feat : use ovpn files directly in /config/openvpn instead of doing a copy in /etc/openvpn as before. This will make any change more obvious to the user.

## 4.6.2_30 (2023-12-30)

- [openvpn] Feat : sanitize ovpn files (disabling ipv6 as not supported by HA, ensuring CRLF, ensure trailing new line, checking paths of referenced static files...)
- [openvpn] Feat : if no ovpn is referred in the option, it will use a random one from the openvpn folder (from https://github.com/Trigus42/alpine-qbittorrentvpn)
- [qbittorrent] Fix : avoid addon restart at each start (due to blanks being cleaned in the whitelist field)
- [general] Fix : reduce cron log level to avoid spam

## 4.6.2_27_reverted (2023-12-23)

- &#9888; BREAKING CHANGE : I've decided to revert to the initial upstream image, apologies for this whole incovenience. After receiving many constructive (or plainly negative) feedbacks I have decided it was just not worth it to implement a new upstream image supposed to prevent ip leak for openvpn, plus wireguard support, and decided to just restore my own code. I've still kept qbit_manage, and will perhaps implement wireguard in the future but with my own code. As the databases were migrated for users to the new config locations, I've decided to keep it like that. It is more sustainable as HA is pushing in this direction and allows to backup the config with the addon (which was not the case previously).

- &#9888; ACTION (preferred) : Please restore a backup prior to the versions containing wireguard_openvpn in the name, then update (as was mentioned in the 4.6.2-5wireguard_openvpn changelog asking a full backup prior to update). This will make sure all your options are kept and you don't need to reconfigure

- &#9888; IF NO BACKUP : You'll need to update directly, but you'll need to reconfigure the addon (in theory the database should be kept)

## 4.6.2-23_wireguard_openvpn (2023-12-15)

- Perform migration of previous files a single time to allow backup restore prior to the change of image

## 4.6.2-20_wireguard_openvpn (2023-12-14)

- Minor bugs fixed
- Sanitize the ovpn file
- Implement a sleep period to wait until vpn is up on faster systems
- qbit_manage : add run command

## 4.6.2-16_wireguard_openvpn (2023-12-13)

- Minor bugs fixed
- Remove route-nopull to allow upstream scripts
- &#9888; PLEASE READ CHANGELOG OF "4.6.2-5wireguard_openvpn" FIRST
- Correct ssl usage : either with HA certificates or self-generated
- Corrected 00-smb_mounts.sh logic for servers that don't support anonymous access
- Readme : instructions on setting up Jackett as qbittorrent engine

## 4.6.2-5wireguard_openvpn (2023-12-09)

- MAKE A FULL BACKUP BEFORE UPDATING !
- &#9888; BREAKING CHANGE : upstream container switched to trigus42/qbittorrentvpn. All options will be migrated. Please double check all your options as the default behavior might have changed.
- &#9888; BREAKING CHANGE : default password changed from "adminadmin" to "homeassistant". Please change from webui
- &#9888; MAJOR CHANGE : switch to the new config logic from homeassistant. Your configuration files will have migrated from /config/hassio_addons/qBittorrent et a folder only accessible from my Filebrowser addon called /app_configs/something-qBittorrent. This avoids the addon to mess with your homeassistant configuration folder, and allows to backup the options. Migration of data, custom configs, and custom scripts should be automatic. Please be sure to update all your links however ! For more information, see here : https://developers.home-assistant.io/blog/2023/11/06/public-addon-config/
- FEAT : wireguard support, see trigus42/qbittorrentvpn
- FEAT : addition of qbit_manage application through an addon option. Please customize the configuration file in /config/xxx-qBittorrent/qbit_manage/qbit_manage.yml
- Fix : avoid crond messages spaming https://github.com/alexbelgium/hassio-addons/issues/1111

## 4.6.2 (2023-12-02)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.6.1-6 (2023-11-22)

- Minor bugs fixed

## 4.6.1-5 (2023-11-22)

- Minor bugs fixed
- Selecting qbit webui also applies it to ingress. Otherwise, default is vuetorrent

## 4.6.1-3 (2023-11-22)

- Minor bugs fixed
- Restart the addon after setting the default password

## 4.6.1-2 (2023-11-22)

- Minor bugs fixed
- Re-add default username (admin) and password (homeassistant)

## 4.6.1 (2023-11-21)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.6.0-3 (2023-11-06)

- Minor bugs fixed
- Ingress webui update at start

## 4.6.0-2 (2023-10-30)

- Minor bugs fixed

## 4.6.0-WITHOUT_VPN (2023-10-30)

- Minor bugs fixed

## 4.6.0 (2023-10-28)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.5-4 (2023-09-30)

- Minor bugs fixed
- Avoid crash when using smbv1

## 4.5.5 (2023-09-02)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.4-2 (2023-06-24)

- Minor bugs fixed
- armv7 not supported anymore by linuxserver, it is pinned to latest working version

## 4.5.4 (2023-06-24)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.3-r0-2 (2023-06-12)

- Minor bugs fixed
- Evaluate smb v2 before v1

## 4.5.3-r0 (2023-06-07)

- Minor bugs fixed

## 4.5.3 (2023-06-03)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.2-3 (2023-04-22)

- Minor bugs fixed
- Fix multi smb mounts

## 4.5.2-2 (2023-03-19)

- Minor bugs fixed
- Align exec code with upstream

## 4.5.2 (2023-03-18)

- Update to latest version from linuxserver/docker-qbittorrent
- Correct downloads folder

## 4.5.2-r0-ls250-2 (2023-03-13)

- Minor bug fixes
- Try solving sed error message #755

## 4.5.2-r0-ls250-2 (2023-03-11)

- Bug updates
- Add lsio branding
- Implement healthcheck

## 4.5.2-r0-ls250 (2023-03-11)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.2-r0-ls249 (2023-03-04)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.1-r1-ls246 (2023-02-25)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.1-r1-ls245 (2023-02-19)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls243 (2023-02-11)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls242 (2023-02-04)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls241 (2023-01-28)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls240 (2023-01-21)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls239 (2023-01-14)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls238 (2023-01-07)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls237 (2022-12-31)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r1-ls236 (2022-12-25)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r0-ls234 (2022-12-13)

- Update to latest version from linuxserver/docker-qbittorrent
- Fix : using options Savepath for download folder

## 4.5.0-r0-ls233 (2022-12-06)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r0-ls232 (2022-12-01)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.5.0-r0-ls231 (2022-11-29)

- Update to latest version from linuxserver/docker-qbittorrent
- WARNING : update to supervisor 2022.11 before installing

## 4.4.5-r3-ls230 (2022-11-22)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r3-ls229 (2022-11-14)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r2-ls227 (2022-11-08)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r2-ls226 (2022-11-01)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r2-ls224 (2022-10-25)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r1-ls223 (2022-10-20)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls222 (2022-10-18)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls221 (2022-10-11)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls219 (2022-10-04)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls218 (2022-09-27)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls217 (2022-09-22)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls216 (2022-09-20)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls215 (2022-09-13)

- Update to latest version from linuxserver/docker-qbittorrent
- Config folder moved to /config/addons_config/qbittorrent

## 4.4.5-r0-ls214 (2022-09-09)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.5-r0-ls213 (2022-09-01)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls211 (2022-08-30)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls210 (2022-08-13)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls209 (2022-08-09)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls208 (2022-08-04)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls207 (2022-07-26)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls206 (2022-07-12)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls205 (2022-07-05)

- Update to latest version from linuxserver/docker-qbittorrent
- Default port changed from 6881 to 59595 ; reset your port settings if it doesn't change

## 4.4.3.1-r1-ls204 (2022-06-18)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls201 (2022-06-14)

- Update to latest version from linuxserver/docker-qbittorrent
- Addition of optional noserverino in smb mount code

## 4.4.3.1-r1-ls200 (2022-06-06)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r1-ls199 (2022-06-02)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3.1-r0-ls198 (2022-05-31)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3-r0-ls197 (2022-05-26)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.3-r0-ls195 (2022-05-24)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.2-r5-ls193 (2022-05-17)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.2-r4-ls191 (2022-05-10)

- Update to latest version from linuxserver/docker-qbittorrent
- Feature : message in log showing if vpn alt mode is working

## 4.4.2-r4-ls190 (2022-05-03)

- Update to latest version from linuxserver/docker-qbittorrent

## 4.4.2-r4-ls189 (2022-04-27)

- Update to latest version from linuxserver/docker-qbittorrent
- New feature "silent" : true shows only error messages of qbittorrent and nginx
- New feature "openvpn_alt_mode": bind at container level and not app level
- Add codenotary sign
- Fix openvpn interface bind
- Fix qb-web custom ui
- Fix download folder

## release-4.4.1-ls172 (2022-02-20)

- Update to latest version from linuxserver/docker-qbittorrent
- Complete rebase to alpine
- Fix custom DNS
- Host header validation disabled (avoids ingress issues)
- Removed openvpn_alternative_mode (please delete from config), now default
- Changed openvpn mode to interface binding (no ip leakage)

## 14.3.9.99202110311443-7435-01519b5e7ubuntu20.04.1-ls166 (2022-01-07)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.9.99202110311443-7435-01519b5e7ubuntu20.04.1-ls165 (2022-01-04)

- Update to latest version from linuxserver/docker-qbittorrent
- Removed watchdog
- New standardized logic for Dockerfile build and packages installation
- Allow mounting nvme
- Allow mounting local drives by label. Just pust the label instead of sda1 for example

## 14.3.9.99202110311443-7435-01519b5e7ubuntu20.04.1-ls159 (2021-10-31)

- Update to latest version from linuxserver/docker-qbittorrent
- SMB : accepts several disks separated by commas mounted in /mnt/$sharename

## 14.3.8.99202110120741-7429-1bae770b2ubuntu20.04.1-ls158 (2021-10-13)

- Update to latest version from linuxserver/docker-qbittorrent
- Added watchdog feature

## 14.3.8.99202110081405-7423-ac5c264e6ubuntu20.04.1-ls157 (2021-10-08)

- Update to latest version from linuxserver/docker-qbittorrent
- Allow mounting local drives. Set "localdisks" to your disk name such as sda1
- Added auto stop, just set the run_duration optional setting

## 14.3.8.99202109100310-7422-338d9a084ubuntu20.04.1-ls154 (2021-09-10)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.8.99202108291924-7418-9392ce436ubuntu20.04.1-ls152 (2021-08-31)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.7.99202108230857-7410-fefce0337ubuntu20.04.1-ls151 (2021-08-24)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.7.99202108032349-7395-0415c0c6fubuntu20.04.1-ls149 (2021-08-05)

- Update to latest version from linuxserver/docker-qbittorrent
- Improved smb mount code

## 14.3.6.99202107121017-7389-3ac8c97e6ubuntu20.04.1-ls145 (2021-07-13)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.6.99202107050919-7388-ede42910dubuntu20.04.1-ls143 (2021-07-05)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.6.99202106272003-7387-ac8105c30ubuntu20.04.1-ls141 (2021-06-28)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.5.99202106211645-7376-e25948e73ubuntu20.04.1-ls140 (2021-06-22)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.5.99202106201814-7376-e25948e73ubuntu20.04.1-ls139 (2021-06-21)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.5.99202106191735-7376-e25948e73ubuntu20.04.1-ls138 (2021-06-20)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.5.99202106151345-7374-667d4e421ubuntu20.04.1-ls137 (2021-06-16)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.5.99202106080759-7366-33e090cfcubuntu20.04.1-ls136 (2021-06-09)

- Update to latest version from linuxserver/docker-qbittorrent
- Add banner in log
- New option openvpn_alternative_mode, binds only ovpn to qbittorrent and not webui

## 14.3.5.99202105022253-7365-063844ed4ubuntu20.04.1-ls133 (2021-05-11)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.5.99202105022253-7365-063844ed4ubuntu20.04.1-ls132 (2021-05-04)

- Update to latest version from linuxserver/docker-qbittorrent
- New option : use specific DNS instead of the router ones to avoid spamming, especially useful if using adguard home/pihole. Keep blank to use the router dns.

## 14.3.4.99202104300534-7354-9f8a6e8fbubuntu20.04.1-ls131 (2021-05-01)

- Update to latest version from linuxserver/docker-qbittorrent
- Robust the smb script to test for several common options
- smbv1 bit is not used anymore

## 14.3.4.99202104281424-7353-7dd9e7343ubuntu20.04.1-ls130 (2021-04-29)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.4.99202104250604-7352-b2a43eeffubuntu20.04.1-ls129 (2021-04-27)

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.4.99202104250604-7352-b2a43eeffubuntu20.04.1-ls128

- Update to latest version from linuxserver/docker-qbittorrent
- Clarified steps to check in case of smb mount fail
- New option : set domain for smb share
- Addition of openvpn support

## 14.3.4.99202104180633-7350-2c8f322afubuntu20.04.1-ls127

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.4.99202104090418-7349-789803700ubuntu20.04.1-ls126

- Update to latest version from linuxserver/docker-qbittorrent
- Addition of ingress
- Viewtorrent as default ui

## 14.3.4.99202104031018-7348-2b6baa609ubuntu20.04.1-ls125

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.3.99202103251603-7345-332b173e0ubuntu20.04.1-ls122

- Update to latest version from linuxserver/docker-qbittorrent ; Rebase to focal.

## 14.3.3.99202101191832-7248-da0b276d5ubuntu20.04.1-ls120

- Update to latest version from linuxserver/docker-qbittorrent ; Stop creating /config/data directory on startup

## 14.3.3.99202101191832-7248-da0b276d5ubuntu20.04.1-ls119

- Update to latest version from linuxserver/docker-qbittorrent ; Fix adding search engine plugin

## 14.3.3.99202101191832-7248-da0b276d5ubuntu20.04.1-ls118

- Update to latest version from linuxserver/docker-qbittorrent
- Allow mounting shares named \ip\share in addition to //ip/share

## 14.3.3.99202101191832-7248-da0b276d5ubuntu20.04.1-ls117

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.3.99202101191832-7248-da0b276d5ubuntu20.04.1-ls116

- Correct VueTorrent link

## 14.3.3.99202101191832-7248-da0b276d5ubuntu20.04.1-ls115

- New configuration option : set download path
- New configuration option : set username for webUI
- New feature : mount smb share in protected mode
- New feature : mount multiple smb shares
- New config/feature : mount smbv1
- Changed path : changed smb mount path from /storage/externalcifs to /mnt/$NAS name
- Removed feature : ability to remove protection and mount local hdd, to increase the addon score
- Update to latest version from linuxserver/docker-qbittorrent
- Enabling of custom webUI from configuration

## 14.3.3.99202101191832-7248-da0b276d5ubuntu18.04.1-ls114

- Update to latest version from linuxserver/docker-qbittorrent

## 14.3.3.99202101191832-7248-da0b276d5ubuntu18.04.1-ls113

- Update to latest version from linuxserver/docker-qbittorrent
- LAN_NETWORK option
- Enables PUID/PGID options
- Addition of ssl options
- Addition of possibility to mount local disc or smb
