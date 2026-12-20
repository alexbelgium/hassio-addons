# Home assistant add-on: gazpar2mqtt


I maintain this and other Home Assistant add-ons in my free time: keeping up with upstream changes, HA changes, and testing on real hardware takes a lot of time (and some money). I use around 5-10 of my >110 addons so regularly I install test machines (and purchase some test services such as vpn) that I don't use myself to troubleshoot and improve the addons

If this add-on saves you time or makes your setup easier, I would be very grateful for your support!

[![Buy me a coffee][donation-badge]](https://www.buymeacoffee.com/alexbelgium)
[![Donate via PayPal][paypal-badge]](https://www.paypal.com/donate/?hosted_button_id=DZFULJZTP3UQA)

## Addon informations

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fgazpar2mqtt%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fgazpar2mqtt%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fgazpar2mqtt%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/weekly-supelinter.yaml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/weekly-supelinter.yaml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

[donation-badge]: https://img.shields.io/badge/Buy%20me%20a%20coffee-%23d32f2f?logo=buy-me-a-coffee&style=flat&logoColor=white
[paypal-badge]: https://img.shields.io/badge/Donate%20via%20PayPal-0070BA?logo=paypal&style=flat&logoColor=white

_Thanks to everyone having starred my repo! To star it click on the image below, then it will be on top right. Thanks!_

[![Stargazers repo roster for @alexbelgium/hassio-addons](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/.github/stars2.svg)](https://github.com/alexbelgium/hassio-addons/stargazers)

![downloads evolution](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/gazpar2mqtt/stats.png)

## ⚠ Configuration moved to the app config folder

From version 0.3.1.1, this app keeps its data in its own app config folder (`/app_configs/xxx-gazpar2mqtt`, shown as `addon_configs` in the Samba or File editor apps), which is included in this app's own backups. At its first start it copies your existing files from the folder of the `CONFIG_LOCATION` file (by default `/homeassistant/gazpar2mqtt`) into that folder, at the same path, together with your custom script from `/homeassistant/addons_autoscripts` if you had one. The options keep their values: inside the app, `/config` is now the app config folder, so a path like `/config/addons_config/...` now points to the copy. Nothing is overwritten and the old files are left unchanged, so you can check the app first and delete them later.

- **The Home Assistant config folder is now read-only** for this app, at `/homeassistant`. It is still read for `!secret` values in `secrets.yaml`.
- **Options pointing to `/homeassistant/...`** must be changed to a path in `/config` (this app's folder) or `/share`. For `/config`, use the same path, then **To copy again** below so the files are copied there.
- **If a file could not be copied**, or a different file with the same name is already there, the log lists it and the app stops instead of starting with incomplete data. Fix the cause and start the app again: the copy is retried.
- **To copy again**, stop the app, delete `.migrated_from_homeassistant` from its app config folder, then start it. Files already there are kept. Only do this when the first copy did not complete: a file the app has changed since then differs from the old one, so the app would stop.

## About

Python script to fetch GRDF data and publish data to a mqtt broker.
See its github for all informations : https://github.com/ssenart/gazpar2mqtt

## Configuration

Use the add-on `env_vars` option to pass extra environment variables (uppercase or lowercase names). See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

This addon fetches gas consumption data from GRDF (French gas utility) and publishes it to MQTT for Home Assistant integration.

### Setup Steps

1. Create a GRDF account at https://monespace.grdf.fr/
2. Configure your GRDF credentials in the config.yaml file
3. Set up MQTT connection details
4. Monitor data retrieval in the addon logs

### Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `CONFIG_LOCATION` | str | `/config/gazpar2mqtt/config.yaml` | Path to configuration file |
| `TZ` | str | `Europe/Paris` | Timezone (e.g., `Europe/London`) |
| `mqtt_autodiscover` | bool | `true` | Enable MQTT autodiscovery |
| `verbose` | bool | `true` | Enable verbose logging |

### Example Configuration

```yaml
CONFIG_LOCATION: "/config/gazpar2mqtt/config.yaml"
TZ: "Europe/Paris"
mqtt_autodiscover: true
verbose: false
```

### Configuration File

The app runs [ssenart/gazpar2mqtt](https://github.com/ssenart/gazpar2mqtt). By default it uses that project's own configuration and secrets templates, which take their values from environment variables. Set them in the `CONFIG_LOCATION` file (default `/config/gazpar2mqtt/config.yaml`, one `KEY: value` per line) or in the `env_vars` option:

```yaml
GRDF_USERNAME: "your@email"
GRDF_PASSWORD: "your password"
GRDF_PCE_IDENTIFIER: "your PCE number"
# Optional
GRDF_SCAN_INTERVAL: 480 # minutes between two retrievals (default 480)
GRDF_LAST_DAYS: 1095 # days of history to retrieve (default 1095)
```

With `mqtt_autodiscover: true`, `MQTT_BROKER`, `MQTT_PORT`, `MQTT_USERNAME` and `MQTT_PASSWORD` come from the Mosquitto app. Otherwise, set them the same way.

For full control, put your own `configuration.yaml` and `secrets.yaml` (in the format of the upstream project) in the same folder as the `CONFIG_LOCATION` file: they are used instead of the templates.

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

