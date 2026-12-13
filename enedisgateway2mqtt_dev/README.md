# Home assistant add-on: MyElectricalData Dev

Dev channel of the [MyElectricalData add-on](../enedisgateway2mqtt/): the same add-on, which also follows upstream pre-releases. Both add-ons are independent: if you run both, enable the Home Assistant export for a given meter in only one of them.


I maintain this and other Home Assistant add-ons in my free time: keeping up with upstream changes, HA changes, and testing on real hardware takes a lot of time (and some money). I use around 5-10 of my >110 addons so regularly I install test machines (and purchase some test services such as vpn) that I don't use myself to troubleshoot and improve the addons

If this add-on saves you time or makes your setup easier, I would be very grateful for your support!

[![Buy me a coffee][donation-badge]](https://www.buymeacoffee.com/alexbelgium)
[![Donate via PayPal][paypal-badge]](https://www.paypal.com/donate/?hosted_button_id=DZFULJZTP3UQA)

## Addon informations

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fenedisgateway2mqtt_dev%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fenedisgateway2mqtt_dev%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fenedisgateway2mqtt_dev%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/weekly-supelinter.yaml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/weekly-supelinter.yaml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

[donation-badge]: https://img.shields.io/badge/Buy%20me%20a%20coffee-%23d32f2f?logo=buy-me-a-coffee&style=flat&logoColor=white
[paypal-badge]: https://img.shields.io/badge/Donate%20via%20PayPal-0070BA?logo=paypal&style=flat&logoColor=white

_Thanks to everyone having starred my repo! To star it click on the image below, then it will be on top right. Thanks!_

[![Stargazers repo roster for @alexbelgium/hassio-addons](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/.github/stars2.svg)](https://github.com/alexbelgium/hassio-addons/stargazers)

![downloads evolution](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/enedisgateway2mqtt_dev/stats.png)

## ⚠ Configuration moved to the app config folder

From version 2.37.6.1, this app keeps its configuration in its own app config folder (`/app_configs/xxx-enedisgateway2mqtt-dev`, shown as `addon_configs` in the Samba or File editor apps), which is included in this app's own backups. The app's own data stays in its internal storage as before; this folder only holds the V1 files used once for the history import. At its first start it copies your existing files from the folder of the `CONFIG_LOCATION` file (by default `/homeassistant/myelectricaldata_dev`) into that folder, together with your custom script from `/homeassistant/addons_autoscripts` if you had one. Then the `CONFIG_LOCATION` option is changed to the new folder (by default `/config/config.yaml`) and the app restarts once. Nothing is overwritten and the old files are left unchanged, so you can check the app first and delete them later.

- **The Home Assistant config folder is now read-only** for this app. It is still read for `!secret` values in `secrets.yaml`.
- **Other options pointing to `/homeassistant/...` or `/config/addons_config/...`** must be changed to a path in `/config` (this app's folder).
- **If a file could not be copied**, or a different file with the same name is already there, the log lists it and the app stops instead of starting with incomplete data. Fix the cause and start the app again: the copy is retried.
- **Paths saved inside the app settings** that still point to `/config/addons_config/...` are listed in the log after the copy. Change them in the app.
- **To copy again**, stop the app, delete `.migrated_from_homeassistant` from its app config folder, then start it. Files already there are kept. Only do this when the first copy did not complete: a file the app has changed since then differs from the old one, so the app would stop.

## About

MyElectricalData V2 synchronizes your Enedis Linky data and can export it to Home Assistant, MQTT, and VictoriaMetrics. [MyElectricalData V2 source](https://github.com/MyElectricalData/myelectricaldata_new)

## Configuration

Create an account on the V2 portal, grant Enedis consent for each meter you want to synchronize, and copy your V2 client credentials to the add-on options. [MyElectricalData V2 portal](https://www.v2.myelectricaldata.fr)

| Option | Default | Description |
|--------|---------|-------------|
| `MED_CLIENT_ID` | Empty | V2 client ID from the portal |
| `MED_CLIENT_SECRET` | Empty | V2 client secret from the portal |
| `CONFIG_LOCATION` | `/config/config.yaml` | Location of the V1 configuration used to locate the history database for import |
| `TZ` | `Europe/Paris` | Add-on timezone |
| `env_vars` | `[]` | Extra environment variables, supplied as name and value pairs |

Use the add-on's **Open Web UI** button or sidebar panel to access the client through Home Assistant Ingress. V2 has no login: anyone who can open it can read the saved Home Assistant token and MQTT password. The panel is limited to administrators, and the direct port (8100) is disabled by default. Port mappings saved with V1 (5000) no longer apply. Set a host port in the add-on network settings only on a network you trust.

Configure exporters in the V2 UI. The forms are prefilled for the Home Assistant Mosquitto add-on (`core-mosquitto`, port `1883`) and for `http://homeassistant:8123`. Enter your broker credentials in the MQTT exporter. For the Home Assistant exporter, use your Home Assistant URL and a long-lived access token created in your Home Assistant user profile.

## Migrating from V1

1. **Back up before updating.** Stop the add-on, create a full Home Assistant backup (including Home Assistant's own database, which holds the Energy statistics) and keep a copy of the V1 `config.yaml` and `cache.db`. If V1 uses PostgreSQL, back up that database too. V2 can only fetch 3 years of daily data and 2 years of load curves again from Enedis: anything older exists only in the V1 database.
2. **Create your V2 account and renew consent.** The V1 API has been retired. Create a new account and grant Enedis consent again for each Linky meter. Get your V2 client ID and secret from the portal. [MyElectricalData V2 portal](https://www.v2.myelectricaldata.fr)
3. **Update the add-on in place.** Set `MED_CLIENT_ID` and `MED_CLIENT_SECRET` in the add-on options. If you had a custom V1 `CONFIG_LOCATION`, keep it pointed at the old `config.yaml`. V2 uses that file only to find the V1 database. It reads a PostgreSQL `storage_uri` or looks for `cache.db` beside the file. The `mqtt_autodiscover` and `verbose` options have been removed.
4. **Start the add-on and check the Dashboard.** The history import runs automatically about five minutes after the first V2 synchronization ends, even if it was cut short. Check the import report in the add-on log and the oldest dates in the UI before deleting any V1 file. If any V1 meters were missing from V2, synchronize them and restart the add-on to retry. The import leaves V1 files untouched and covers meter history. Tempo, EcoWatt, and configuration are excluded.
5. **Use one Home Assistant exporter per meter.** If another MyElectricalData V2 client (such as the Marlboro62 add-on) exports the same meter, enable the Home Assistant export in only one of them: both use the `myelectricaldata` statistics prefix by default.
6. **Decide about the Energy statistics before the first export.** Home Assistant Energy statistic IDs have changed. The V2 **Complet (réinitialise)** export deletes **all** statistics under its prefix, including V1 ones and those of meters absent from the export. To keep them, set a different `statistic_id_prefix` in the Home Assistant exporter before the first export. Then select the V2 statistics in your Energy dashboard, and do not select both sets: overlapping periods would be added together. When a meter has load curve data, only the load curve period appears in the Energy dashboard.
7. **Set up exporters again in the V2 UI.** Linky and Tempo entity IDs are retained. Update references to EcoWatt `J0` to use `j0` and remove references to the retired `_last5day` and `_history` entities. Update MQTT subscribers for the V2 topics. VictoriaMetrics replaces InfluxDB.

The V2 database is stored at `/data/myelectricaldata.db` by default and included in add-on backups. A `DATABASE_URL` set through `env_vars` that points elsewhere must be backed up separately. To roll back, restore the add-on backup made in step 1 (Home Assistant statistics deleted by a V2 export are only in a full backup). The restored V1 client can display existing data but can no longer fetch new data.

## Installation

The installation of this add-on is pretty straightforward and not different in
comparison to installing any other Hass.io add-on.

1. Add my add-ons repository to your home assistant instance (in supervisor addons store at top right, or click button below if you have configured my HA)
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install this add-on.
1. Click the `Save` button to store your configuration.
1. Start the add-on.
1. Check the logs of the add-on to see if everything went well.
1. Carefully configure the add-on to your preferences, see the official documentation for for that.

[repository]: https://github.com/alexbelgium/hassio-addons


