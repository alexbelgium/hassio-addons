 
## 2.76.0 (2027-01-02)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.74.0 (2027-01-01)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.71.1 (2026-12-31)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.70.0 (2026-12-30)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.68.3 (2026-12-29)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.64.2 (2026-12-25)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.64.1 (2026-12-24)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.64.0 (2026-12-23)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.63.4 (2026-12-22)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.60.3 (2026-12-20)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.60.1 (2026-12-19)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.57.1 (2026-12-18)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.55.0 (2026-12-17)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.50.1 (2026-12-16)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.49.3 (2026-12-15)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.46.0.1 (2026-12-14)
- ⚠ Data moved to this app's own config folder (`/app_configs/xxx-enedisgateway2mqtt_dev`), which is included in the app's backups. The files are copied at first start to the same path, so options keep working; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only at `/homeassistant` (still used for `!secret`)

## 2.46.0 (2026-12-14)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.37.6 (2026-12-13)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.37.4 (2026-12-12)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
 
## 2.35.2 (2026-12-11)
- Update to latest version from MyElectricalData/myelectricaldata_new (changelog : https://github.com/MyElectricalData/myelectricaldata_new/releases)
## 2.33.3 (2026-12-10)

- **BREAKING** The dev channel moves to the MyElectricalData V2 client, like the main add-on, and follows V2 pre-releases. It shares its files with the main add-on.
- **BREAKING** The V1 API has been retired ([issue #3317](https://github.com/alexbelgium/hassio-addons/issues/3317)). Create a new V2 account, grant Enedis consent, and enter `MED_CLIENT_ID` and `MED_CLIENT_SECRET` in the add-on options. [MyElectricalData V2](https://www.v2.myelectricaldata.fr)
- **BREAKING** V2 ignores `config.yaml` for runtime configuration. The `mqtt_autodiscover` and `verbose` options are removed. Set up exporters again in the V2 UI.
- **BREAKING** Linky and Tempo entity IDs are retained. EcoWatt uses `j0` in place of `J0`, and the `_last5day` and `_history` entities are gone. MQTT topics have changed, and VictoriaMetrics replaces InfluxDB.
- **BREAKING** Home Assistant Energy statistic IDs have changed. The V2 **Complet (réinitialise)** export deletes all statistics under its prefix, V1 ones included. To keep them, change `statistic_id_prefix` before the first V2 export. With load curve data, the Energy dashboard covers the load curve period only.
- Meter history imports automatically after the first V2 synchronization. V2 itself can only fetch 3 years of daily data and 2 years of load curves again. Tempo, EcoWatt, and configuration are excluded from the import. The V1 `cache.db` and `config.yaml` are never changed: the import reads a temporary copy.
- Make a full Home Assistant backup before updating. To roll back, restore the add-on backup. The restored V1 client can no longer fetch data. The V2 database lives in `/data` and is included in add-on backups.
- **BREAKING** V2 has no login, and anyone who can open it can read the saved Home Assistant token and MQTT password. The sidebar panel is therefore limited to administrators, and the direct port moves from 5000 to 8100 and is disabled by default, so port mappings saved with V1 no longer apply.

## 0.13.4 (2026-01-14)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from m4dm4rtig4n/myelectricaldata (changelog : https://github.com/m4dm4rtig4n/myelectricaldata/releases)

## 0.13.3 (2026-01-13)
- Update to latest version from m4dm4rtig4n/myelectricaldata (changelog : https://github.com/m4dm4rtig4n/myelectricaldata/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release

- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 1.0.0rc14 (2024-08-03)
- Update to latest version from m4dm4rtig4n/myelectricaldata (changelog : https://github.com/m4dm4rtig4n/myelectricaldata/releases)

## 1.0.0rc7 (2024-06-08)
- Update to latest version from m4dm4rtig4n/myelectricaldata (changelog : https://github.com/m4dm4rtig4n/myelectricaldata/releases)

## 1.0.0rc2 (2024-05-25)
- Update to latest version from m4dm4rtig4n/myelectricaldata (changelog : https://github.com/m4dm4rtig4n/myelectricaldata/releases)

## 0.13.0rc4 (2024-03-02)

- Update to latest version from m4dm4rtig4n/myelectricaldata
## 0.13.0-rc.1 (2024-02-27)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.12.0 (2024-02-24)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.11.0 (2024-02-17)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.11.0rc3 (2024-02-14)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.11.0rc1 (2024-02-10)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.10.0rc22 (2024-02-03)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.10.0rc19 (2024-01-27)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.4b3 (2023-12-30)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.4b1 (2023-12-23)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.3 (2023-12-16)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.3b1-6 (2023-11-24)

- Minor bugs fixed

## 0.9.3b1-5 (2023-11-23)

- Minor bugs fixed

## 0.9.3b1-4 (2023-11-23)

- Minor bugs fixed

## 0.9.3b1 (2023-11-04)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.2 (2023-09-23)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.2b9 (2023-09-16)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.2b6 (2023-09-09)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.2b5 (2023-09-02)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.2b2 (2023-08-26)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.2b1 (2023-08-26)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.1b13 (2023-08-19)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.1b12-2 (2023-08-06)

- Minor bugs fixed

## 0.9.1b12 (2023-08-05)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.1b11 (2023-07-29)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.1b7 (2023-07-22)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.1b6 (2023-07-22)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.0b4 (2023-07-15)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.0b2 (2023-05-19)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.9.0b1 (2023-04-21)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.15 (2023-04-15)

- Update to latest version from m4dm4rtig4n/myelectricaldata
- Implemented healthcheck

## 0.8.14b3 (2023-02-11)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.14b2 (2023-02-04)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.14b1 (2023-01-28)

- Update to latest version from m4dm4rtig4n/myelectricaldata
- Ingress addition

## 0.8.13 (2023-01-22)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.8-dev (2022-12-25)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.11-beta1 (2022-12-17)

- Update to latest version from m4dm4rtig4n/myelectricaldata
- Export 5000 port

## 0.8.10 (2022-12-13)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.8 (2022-12-10)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.7 (2022-12-03)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.8-dev (2022-12-03)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.6-dev (2022-12-02)

- Update to latest version from m4dm4rtig4n/myelectricaldata

## 0.8.3-dev (2022-12-01)

- Update to latest version from m4dm4rtig4n/myelectricaldata
- Migration to MyElectricalData
- WARNING : update to supervisor 2022.11 before installing
- Add codenotary sign
- New standardized logic for Dockerfile build and packages installation

## 0.7.7 (2021-11-25)

- Update to latest version from m4dm4rtig4n/enedisgateway2mqtt

## 0.7.8-dev (2021-11-23)

- Update to latest version from m4dm4rtig4n/enedisgateway2mqtt

## 0.7.7-dev (2021-11-23)

- Update to latest version from m4dm4rtig4n/enedisgateway2mqtt

## 0.7.7-dev (2021-11-21)

- Update to latest version from m4dm4rtig4n/enedisgateway2mqtt

## 0.7.5 (2021-11-18)

- Update to latest version from m4dm4rtig4n/enedisgateway2mqtt
- Allows setting TZ

## 0.7.4 (2021-11-18)

- Update to latest version from m4dm4rtig4n/enedisgateway2mqtt

## 0.7.3 (2021-11-18)

- Improve code

## 0.7.1 (2021-11-17)

- Logic change for configuration, from addon options to an external config yaml
- Allows setting options through 3 ways, see addon readme
- Data validation
