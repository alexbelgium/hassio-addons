# Home assistant add-on: elasticsearch server


I maintain this and other Home Assistant add-ons in my free time: keeping up with upstream changes, HA changes, and testing on real hardware takes a lot of time (and some money). I use around 5-10 of my >110 addons so regularly I install test machines (and purchase some test services such as vpn) that I don't use myself to troubleshoot and improve the addons

If this add-on saves you time or makes your setup easier, I would be very grateful for your support!

[![Buy me a coffee][donation-badge]](https://www.buymeacoffee.com/alexbelgium)
[![Donate via PayPal][paypal-badge]](https://www.paypal.com/donate/?hosted_button_id=DZFULJZTP3UQA)

## Addon informations

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Felasticsearch%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Felasticsearch%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Felasticsearch%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/weekly-supelinter.yaml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/weekly-supelinter.yaml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

[donation-badge]: https://img.shields.io/badge/Buy%20me%20a%20coffee-%23d32f2f?logo=buy-me-a-coffee&style=flat&logoColor=white
[paypal-badge]: https://img.shields.io/badge/Donate%20via%20PayPal-0070BA?logo=paypal&style=flat&logoColor=white

_Thanks to everyone having starred my repo! To star it click on the image below, then it will be on top right. Thanks!_

[![Stargazers repo roster for @alexbelgium/hassio-addons](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/.github/stars2.svg)](https://github.com/alexbelgium/hassio-addons/stargazers)

![downloads evolution](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/elasticsearch/stats.png)

## ⚠ Configuration moved to the app config folder

From version 8.19.26.2, this app keeps its `config.yaml` and custom script in its own app config folder (`/app_configs/xxx-elasticsearch`, shown as `addon_configs` in the Samba or File editor apps), which is included in this app's own backups. The Elasticsearch data stays in the app's internal storage as before. At its first start it copies your existing files from `/homeassistant/addons_config/elasticsearch` into that folder, together with your custom script from `/homeassistant/addons_autoscripts` if you had one. Nothing is overwritten and the old files are left unchanged, so you can check the app first and delete them later.

- **The Home Assistant config folder is now read-only** for this app. It is still read for `!secret` values in `secrets.yaml`.
- **Options pointing to `/homeassistant/...` or `/config/addons_config/...`** must be changed to a path in `/config` (this app's folder).
- **If a file could not be copied**, or a different file with the same name is already there, the log lists it and the app stops instead of starting with incomplete data. Fix the cause and start the app again: the copy is retried.
- **To copy again**, stop the app, delete `.migrated_from_homeassistant` from its app config folder, then start it. Files already there are kept. Only do this when the first copy did not complete: a file the app has changed since then differs from the old one, so the app would stop.

## About

---

[Elasticsearch](https://github.com/elastic/elasticsearch) is the distributed, RESTful search and analytics engine at the heart of the [Elastic Stack](https://www.elastic.co/fr/products/).
You can use Elasticsearch to store, search, and manage data for:

- Logs
- Metrics
- A search backend
- Application monitoring
- Endpoint security
- ... and more!

To learn more about Elasticsearch’s features and capabilities, see their [product page](https://www.elastic.co/fr/elasticsearch/) .

Here, this addon is used to single node that can be called from other addons needing it.

## Installation

---

The installation of this add-on is pretty straightforward and not different in comparison to installing any other add-on.

1. Add my add-ons repository to your home assistant instance (in supervisor addons store at top right, or click button below if you have configured my HA) [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
2. Install this add-on.
3. Click the `Save` button to store your configuration.
4. Set the add-on options to your preferences
5. Start the add-on.
6. Check the logs of the add-on to see if everything went well.

## Configuration

Elasticsearch runs as a single-node cluster accessible at <http://homeassistant:9200>.
This addon has no web interface - it provides API endpoints for other applications.

### API Endpoints

- **HTTP API**: Port 9200 for REST API calls
- **Transport**: Port 9300 for internal cluster communication

### Options

No configuration options are available through the addon interface. Elasticsearch is pre-configured for single-node operation with:
- Memory allocation: 1GB heap (ES_JAVA_OPTS, see [Reducing memory use](#reducing-memory-use))
- Discovery type: single-node
- Memory lock: enabled
- Tini subreaper: enabled

### Example Usage

Connect other applications to Elasticsearch using:
- URL: `http://homeassistant:9200`
- No authentication required (local network only)

### Integration Examples

- **Nextcloud**: Configure Full Text Search app to use this Elasticsearch instance
- **Home Assistant**: Use with the Elasticsearch component for event publishing

### Environment variables

Use the add-on `env_vars` option to pass extra environment variables (uppercase or lowercase names). See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

Elasticsearch settings can be set through variables named `ES_SETTING_<SETTING_WITH_UNDERSCORES>`; for example `ES_SETTING_XPACK_SECURITY_ENABLED` maps to `xpack.security.enabled`.

### Reducing memory use

Elasticsearch reserves its whole heap (1 GB by default) at startup. On a small host with a light workload, halve it through `env_vars`:

```yaml
env_vars:
  - name: ES_JAVA_OPTS
    value: "-Xms512M -Xmx512M"
```

Keep both values equal. A smaller heap can make large queries or heavy indexing fail with `circuit_breaking_exception` or out-of-memory errors; remove the entry to go back to 1 GB. Do not set it to an empty value: Elasticsearch would then size its heap automatically from the memory available to the container.

### Security

To preserve the plain-HTTP behavior of previous versions (and compatibility with the Home Assistant Elasticsearch integration), `xpack.security.enabled` defaults to `false`. To enable Elasticsearch security, add `ES_SETTING_XPACK_SECURITY_ENABLED` with value `true` in `env_vars`.

Because the add-on uses the host network, with security disabled Elasticsearch is reachable without authentication on every network interface of the host: anyone on your network can read, change and delete all indexed data. Restrict access with your firewall, or enable security as above. The add-on prints a warning in its startup log while security is left disabled.

## Upgrading from 7.x

The upgrade to Elasticsearch 8.x is automatic and **one-way**:

1. Take a Home Assistant backup of the add-on before updating.
2. Update the add-on and start it. Elasticsearch upgrades the existing indices in place on first start — this can take a while on large datasets; do **not** stop the add-on during the first start.
3. The previous bundled config directory is archived to `/data/config.bak-<old-version>`; re-apply any custom settings to the new config.

Downgrading afterwards is not supported by Elasticsearch — restore the backup instead.

## Integration with HA

Component : https://community.home-assistant.io/t/elasticsearch-component-publish-home-assistant-events-to-elasticsearch/66877

## Support

Create an issue on github
