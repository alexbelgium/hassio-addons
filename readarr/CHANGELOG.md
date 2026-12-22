## 0.4.18.5 (2026-12-22)

- Fix: with `connection_mode: noingress_auth`, the add-on restarted in a loop. One script removed the base URL and another put it back, then restarted
- Fix: the default `ingress_noauth` mode could restart in a loop too, because the login setting it writes was removed again at each start

## 0.4.18.4 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

## 0.4.18.3 (2026-11-17)

- Security: warn in the startup log and README when `connection_mode` is `ingress_noauth` while port 8787 is published. No default changed.

- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Migrate legacy add-on configuration map names to current app configuration terminology.
## 0.4.18-2 (2026-01-08)
- Remove CONFIG_LOCATION option now that config lives under /app_configs by default

## 0.4.18-1 (2026-01-08)
- ⚠ MAJOR CHANGE : switch to the new config logic from homeassistant. Your configuration files will have migrated from /config/addons_config/readarr to a folder only accessible from my Filebrowser addon called /app_configs/xxx-readarr_nas. This avoids the addon to mess with your homeassistant configuration folder, and allows to backup the options. Migration of data should be automatic. Please be sure to update all your links however ! For more information, see here : https://developers.home-assistant.io/blog/2023/11/06/public-addon-config/

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 0.4.19.2811 (2025-06-28)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.19.2810 (2025-06-21)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.18.2805 (2025-06-13)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.17.2800 (2025-06-07)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.17.2795 (2025-05-10)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.16.2788 (2025-04-26)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.15.2787 (2025-04-19)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.14.2782 (2025-04-12)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.14.2764 (2025-04-05)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.13.2760 (2025-03-29)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.13.2754 (2025-03-15)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.12.2753 (2025-03-08)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.11.2747 (2025-03-01)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.11.2738 (2025-02-21)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.11.2737 (2025-02-15)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.11.2736 (2025-02-08)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.11.2735 (2025-02-01)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.10.2734 (2025-01-25)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.9.2730 (2025-01-18)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.8.2726 (2025-01-11)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.7.2718 (2025-01-04)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.7.2715 (2024-12-28)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.6.2711 (2024-12-21)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.6.2701 (2024-12-14)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.5.2696 (2024-12-07)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.5.2691 (2024-11-30)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.4.2686 (2024-11-23)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.4.2683 (2024-11-16)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.4.2666 (2024-11-09)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.3.2663 (2024-11-02)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.3.2662 (2024-11-02)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.2.2653 (2024-10-26)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.1.2648 (2024-10-12)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.1.2642 (2024-10-05)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.0.2630 (2024-09-28)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.4.0.2593 (2024-07-27)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.32.2587 (2024-07-20)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.31.2578 (2024-07-13)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.30.2576-2 (2024-07-06)

- Minor bugs fixed

## 0.3.30.2576 (2024-07-06)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.30.2572 (2024-06-29)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.29.2565 (2024-06-15)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.28.2554 (2024-06-08)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.28.2548 (2024-05-25)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.27.2538 (2024-05-11)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.25.2515 (2024-04-27)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)
- Fix : not starting

- BREAKING CHANGE : ingress_disabled option removed. Instead, a new option connection_mode is added. It has 3 modes : ingress_noauth (default, disables authentification to allow a seamless ingress integration), noingress_auth (disables ingress to allow a simpler external url, enables authentification), ingress_auth (enables both ingress and authentification). Thanks @Ni3kjm !

## 0.3.24.2509 (2024-04-20)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.23.2506 (2024-04-13)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.22.2487 (2024-03-30)

- Update to latest version from linuxserver/docker-readarr (changelog : https://github.com/linuxserver/docker-readarr/releases)

## 0.3.21.2475 (2024-03-23)

- Update to latest version from linuxserver/docker-readarr

## 0.3.21.2457 (2024-03-16)

- Update to latest version from linuxserver/docker-readarr

## 0.3.20.2452 (2024-03-09)

- Update to latest version from linuxserver/docker-readarr

## 0.3.19.2437 (2024-02-24)

- Update to latest version from linuxserver/docker-readarr

## 0.3.19.2424 (2024-02-17)

- Update to latest version from linuxserver/docker-readarr

## 0.3.18.2411 (2024-02-03)

- Update to latest version from linuxserver/docker-readarr

## 0.3.17.2406 (2024-01-27)

- Update to latest version from linuxserver/docker-readarr

## 0.3.16.2387 (2024-01-20)

- Update to latest version from linuxserver/docker-readarr
- There is now an official addon in the community repository, you should migrate to it !

## 0.3.15.2376 (2024-01-13)

- Update to latest version from linuxserver/docker-readarr

## 0.3.14.2354 (2024-01-06)

- Update to latest version from linuxserver/docker-readarr

## 0.3.14.2348 (2023-12-30)

- Update to latest version from linuxserver/docker-readarr

## 0.3.13.2334 (2023-12-23)

- Update to latest version from linuxserver/docker-readarr

## 0.3.12.2326 (2023-12-16)

- Update to latest version from linuxserver/docker-readarr

## 0.3.11.2319 (2023-12-10)

- Update to latest version from linuxserver/docker-readarr

## 0.3.10.2287-13 (2023-11-24)

- Minor bugs fixed
- Add text message to clarify url for login (if disabled or not)
- Fix error "Requested value \u0027external\u0027 was not found"

## 0.3.10.2287-11 (2023-11-23)

- Minor bugs fixed

## 0.3.10.2287-10 (2023-11-23)

- Minor bugs fixed

## 0.3.10.2287-9 (2023-11-23)

- Minor bugs fixed

## 0.3.10.2287-8 (2023-11-23)

- Minor bugs fixed
- Fix : restore normal working

## 0.3.10.2287-6 (2023-11-21)

- Minor bugs fixed

## 0.3.10.2287 (2023-11-04)

- Update to latest version from linuxserver/docker-readarr
- Fix : disable authentification when using ingress

## 0.3.9.2272 (2023-10-20)

- Update to latest version from linuxserver/docker-readarr

## 0.3.8.2267 (2023-10-14)

- Update to latest version from linuxserver/docker-readarr

## 0.3.7.2257 (2023-10-07)

- Update to latest version from linuxserver/docker-readarr

## 0.3.6.2232 (2023-09-23)

- Update to latest version from linuxserver/docker-readarr

## 0.3.4.2207 (2023-09-09)

- Update to latest version from linuxserver/docker-readarr

## 0.3.4.2193 (2023-09-02)

- Update to latest version from linuxserver/docker-readarr

## 0.3.4.2187 (2023-08-27)

- Update to latest version from linuxserver/docker-readarr

## 0.3.4.2184 (2023-08-26)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.3.4.2184-ls214 (2023-08-26)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.3.3.2150-ls202 (2023-08-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.3.1.2096-ls193 (2023-08-12)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.3.1.2096-ls192 (2023-08-05)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.2.4.1999-ls189 (2023-07-29)

- Update to latest version from linuxserver/docker-readarr

## develop-0.2.4.1999-ls55 (2023-07-23)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.2.4.1999-ls188 (2023-07-22)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.2.3.1953-ls186 (2023-07-15)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.2.2.1931-ls184 (2023-07-08)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.2.1.1915-ls183 (2023-07-01)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.2.0.1908-ls183 (2023-06-24)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.9.1894-ls182 (2023-06-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.8.1883-ls180 (2023-06-10)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.7.1882-ls179 (2023-06-03)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.6.1865-ls178 (2023-05-27)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.5.1831-ls175 (2023-05-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.5.1801-ls175 (2023-05-13)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.5.1718-ls173-2 (2023-05-12)

- Minor bugs fixed

## nightly-0.1.5.1718-ls173 (2023-05-06)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.4.1596-ls171 (2023-04-29)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.4.1596-ls170 (2023-04-21)

- Update to latest version from linuxserver/docker-readarr

## develop-0.1.4.1596-ls39 (2023-04-08)

- Update to latest version from linuxserver/docker-readarr

## develop-0.1.4.1596-ls38 (2023-03-31)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.4.1596-ls167 (2023-03-24)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.4.1596-ls166 (2023-03-04)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.4.1591-ls165 (2023-02-25)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.3.1584-ls163 (2023-02-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.3.1573-ls161 (2023-02-11)

- Update to latest version from linuxserver/docker-readarr
- Add ingress_disabled option
- Ingress addition
- Base url set to "readarr"

## nightly-0.1.2.1558-ls159 (2023-02-04)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.2.1544-ls158 (2023-01-28)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.2.1533-ls155 (2023-01-22)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1527-ls153 (2023-01-21)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1526-ls151 (2023-01-14)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1504-ls149 (2022-12-31)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1504-ls148 (2022-12-25)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1504-ls146 (2022-12-01)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1494-ls145 (2022-11-27)

- Update to latest version from linuxserver/docker-readarr
- WARNING : update to supervisor 2022.11 before installing

## nightly-0.1.1.1459-ls144 (2022-11-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1459-ls143 (2022-11-11)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1459-ls142 (2022-11-05)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1426-ls139 (2022-11-01)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1426-ls138 (2022-10-29)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1426-ls137 (2022-09-27)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1409-ls136 (2022-09-24)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1409-ls135 (2022-09-01)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1409-ls134 (2022-08-26)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1409-ls133 (2022-08-16)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1402-ls131 (2022-08-11)

- Update to latest version from linuxserver/docker-readarr
- Config changed to /config/addons_config/readarr

## nightly-0.1.1.1402-ls130 (2022-08-06)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1394-ls128 (2022-07-28)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1383-ls127 (2022-07-23)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1383-ls126 (2022-07-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1377-ls125 (2022-07-09)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1377-ls124 (2022-06-23)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1374-ls123 (2022-06-18)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1372-ls122 (2022-06-16)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1352-ls121 (2022-05-31)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1337-ls119 (2022-05-26)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1323-ls117 (2022-05-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1320-ls116 (2022-05-12)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1320-ls115 (2022-05-11)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1318-ls114 (2022-05-10)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1314-ls113 (2022-05-05)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1314-ls112 (2022-04-28)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1314-ls111 (2022-04-26)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1312-ls110 (2022-04-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1306-ls109 (2022-04-14)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1306-ls108 (2022-04-09)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1302-ls107 (2022-04-07)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1297-ls106 (2022-04-05)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1287-ls105 (2022-04-02)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1287-ls104 (2022-03-24)

- Update to latest version from linuxserver/docker-readarr
- Add codenotary sign

## nightly-0.1.1.1281-ls103 (2022-03-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1281-ls102 (2022-03-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1278-ls101 (2022-03-10)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1273-ls99 (2022-03-08)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1273-ls98 (2022-03-08)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1268-ls97 (2022-03-06)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1259-ls96 (2022-02-22)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.1.1251-ls95 (2022-02-22)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1248-ls94 (2022-02-21)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1245-ls34 (2022-02-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1244-ls33 (2022-02-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1242-ls31 (2022-02-12)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1240-ls30 (2022-02-10)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1232-ls29 (2022-02-07)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1232-ls28 (2022-02-05)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1225-ls27 (2022-02-04)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1225-ls26 (2022-01-27)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1222-ls24 (2022-01-25)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1218-ls22 (2022-01-24)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1211-ls21 (2022-01-23)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1209-ls20 (2022-01-21)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1208-ls19 (2022-01-21)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1190-ls17 (2022-01-20)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1189-ls16 (2022-01-20)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1181-ls14 (2022-01-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1175-ls12 (2022-01-18)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1162-ls66 (2022-01-16)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1161-ls65 (2022-01-15)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1156-ls5 (2022-01-04)

- Update to latest version from linuxserver/docker-readarr

## nightly-alpine-0.1.0.1154-ls4

- uppdated to version ls4

## nightly-alpine-0.1.0.1154-ls3 (2022-01-01)

- Update to latest version from linuxserver/docker-readarr
- Cleanup: config base folder changed to /config/addons_config (thanks @bruvv)

## nightly-0.1.0.1149-ls59 (2021-12-28)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1144-ls58 (2021-12-25)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1142-ls56 (2021-12-20)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1137-ls55 (2021-12-18)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1133-ls54 (2021-12-16)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1126-ls53 (2021-12-16)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1117-ls52 (2021-12-12)

- Update to latest version from linuxserver/docker-readarr
- New standardized logic for Dockerfile build and packages installation
- Allow to define the config location

## nightly-0.1.0.1095-ls51 (2021-12-09)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1092-ls50 (2021-12-09)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1085-ls49 (2021-12-07)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1083-ls48 (2021-12-03)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1081-ls46 (2021-12-03)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1072-ls42 (2021-12-02)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1071-ls41 (2021-11-30)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1060-ls39 (2021-11-24)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1054-ls37 (2021-11-24)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1053-ls36 (2021-11-23)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1050-ls35 (2021-11-20)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1041-ls34 (2021-11-17)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1035-ls33 (2021-11-15)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1024-ls29 (2021-11-14)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1019-ls28 (2021-11-13)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1011-ls25 (2021-11-11)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.1006-ls24 (2021-11-07)

- Update to latest version from linuxserver/docker-readarr
- Allow mounting local drives by label. Just pust the label instead of sda1 for example

## nightly-0.1.0.1003-ls22 (2021-10-28)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.998-ls20 (2021-10-23)

- Update to latest version from linuxserver/docker-readarr
- SMB : accepts several disks separated by commas mounted in /mnt/$sharename

## nightly-0.1.0.997-ls19 (2021-10-19)

- Update to latest version from linuxserver/docker-readarr

## nightly-0.1.0.991-ls16 (2021-10-13)

- Update to latest version from linuxserver/docker-readarr
- Initial release (nightly builds)
