# Home assistant add-on: Immich OpenVINO

⚠️ The project is under very active development. Expect bugs and changes. Do not use it as the only way to store your photos and videos! (from the developer)


I maintain this and other Home Assistant add-ons in my free time: keeping up with upstream changes, HA changes, and testing on real hardware takes a lot of time (and some money). I use around 5-10 of my >110 addons so regularly I install test machines (and purchase some test services such as vpn) that I don't use myself to troubleshoot and improve the addons

If this add-on saves you time or makes your setup easier, I would be very grateful for your support!

[![Buy me a coffee][donation-badge]](https://www.buymeacoffee.com/alexbelgium)
[![Donate via PayPal][paypal-badge]](https://www.paypal.com/donate/?hosted_button_id=DZFULJZTP3UQA)

## Addon informations

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fimmich_openvino%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fimmich_openvino%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fimmich_openvino%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/weekly-supelinter.yaml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/weekly-supelinter.yaml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

[donation-badge]: https://img.shields.io/badge/Buy%20me%20a%20coffee-%23d32f2f?logo=buy-me-a-coffee&style=flat&logoColor=white
[paypal-badge]: https://img.shields.io/badge/Donate%20via%20PayPal-0070BA?logo=paypal&style=flat&logoColor=white

_Thanks to everyone having starred my repo! To star it click on the image below, then it will be on top right. Thanks!_

[![Stargazers repo roster for @alexbelgium/hassio-addons](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/.github/stars2.svg)](https://github.com/alexbelgium/hassio-addons/stargazers)

![downloads evolution](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/immich_openvino/stats.png)

## ⚠ Home Assistant config folder is now read-only

This app now only has read-only access to the Home Assistant configuration folder (`/homeassistant`), so it can still read `secrets.yaml` for `!secret` values. Its configuration lives in its own app config folder (`/app_configs/xxx-immich_openvino`, shown as `addon_configs` in the Samba or File editor apps), which is included in this app's own backups. Files stored in `/share` or `/media`, such as a media library or downloads, are not in that folder and are not part of that backup. The PostgreSQL database runs in a separate app or server (`DB_HOSTNAME`) and needs its own backup.

- **Upgrading from a very old version of the immich app?** Data that was never moved is still in `/homeassistant/addons_config/immich`. Stop the app, copy the content of that folder into `/app_configs/xxx-immich_openvino`, then start the app again.
- **Leftover folders** in the Home Assistant config folder whose name ends with `_migrated`, or that contain a `migrated` file, are old copies. Earlier migrations could skip files without warning, so compare them with this app's folder and copy anything missing before deleting them.
- **Options pointing to `/homeassistant/...`** can no longer be written to, and the app may fail to start until you change them. Use a path in `/config` (this app's folder), `/share` or `/media` instead. Stop the app and copy the existing files to the new path before you change the option.

## About

Self-hosted photo and video backup solution directly from your mobile phone with OpenVINO hardware acceleration support. This is the OpenVINO-enabled variant of Immich that provides hardware acceleration for machine learning tasks using Intel GPUs and CPUs.

This addon is based on the [docker image](https://github.com/imagegenius/docker-immich) from imagegenius with OpenVINO support enabled for enhanced performance on Intel hardware.

## Immich v4

This add-on tracks **Immich v4** (built on the `ghcr.io/imagegenius/immich:4-openvino` image line).

- **Back up first**: back up the PostgreSQL database before upgrading. Immich migrates it at the first start, and v3 refuses to start on a migrated database, so going back means restoring that backup too. A Home Assistant backup of this add-on does not contain the database: back up the PostgreSQL add-on as well.
- **Database**: Immich v4 requires PostgreSQL 14 or newer with **VectorChord (`vchord`) 0.4 or newer**. The `Postgres 15` and `Postgres latest` add-ons in this repository meet this when up to date. Moving to PostgreSQL 19 is optional.
- **Mobile app**: version 3 or newer is required.
- **Machine learning**: The image now sets the machine learning URL through an environment variable, which locks that field in the Immich settings. A URL you had already saved there is kept. To change it, set `IMMICH_CONFIG_MACHINE_LEARNING_URLS` in `env_vars` (comma-separated list; `http://127.0.0.1:3003` is the built-in server). `DISABLE_MACHINE_LEARNING: true` now also turns off a remote server enabled in the Immich settings: with a remote URL, leave it at `false`, the built-in server then stays off by itself.
- **Immich in a dashboard (iframe)**: Immich v4 sends security headers by default, which block embedding it in another site such as a Home Assistant webpage card, and block custom map servers. To go back to the previous behaviour, set `IMMICH_HELMET_FILE` to `false` in `env_vars`.
- **Immich over HTTPS**: these headers include HSTS. If you open Immich over HTTPS on the same host name as another service that only uses plain HTTP, such as Home Assistant on port 8123, browsers will then force HTTPS for that service too. To avoid this, set `IMMICH_HELMET_FILE` to `false` before upgrading: a browser that already received HSTS keeps it for up to a year, or until you clear it for that host name in the browser.
- **Reverse proxy**: it must pass the original `Host` header, otherwise Immich v4 can reject changes with `Cross-origin request blocked`.
- **Config file**: if you use `IMMICH_CONFIG_FILE`, settings missing from that file now come from the ones saved in the Immich settings instead of the defaults. Check that no old setting becomes active again.
- **Shared links and API scripts**: links created through the API no longer allow uploads unless `allowUpload` is `true`, and several API fields changed. Check your own scripts against the migration guide.
- **Companion add-ons**: as of 2026-12-25, the current Immich Frame and Immich Power Tools add-ons worked with Immich v4 in our tests. Immich Frame 1.0.41.0 is the first version officially made for v4, so update that add-on once it is offered. In Immich Power Tools, people lists and photo counts may be wrong when several users share people, until its [fix](https://github.com/immich-power-tools/immich-power-tools/pull/365) is released.
- **CPU**: on `amd64`, machine learning requires an x86-64-v2 (or newer) CPU, as with v3.

See the official [v4 migration guide](https://immich.app/blog/v4-migration) for details.

## Hardware Requirements

- **Intel Hardware**: Compatible Intel CPU or Intel integrated/discrete GPU
- **OpenVINO Support**: Intel hardware with OpenVINO toolkit compatibility
- **Architecture**: AMD64 only (OpenVINO support optimized for Intel x86-64 architectures)
- **Intel GPU Drivers**: Intel GPU drivers properly installed on the host system (for Intel GPU acceleration)

## Configuration

Webui can be found at `<your-ip>:8080`. PostgreSQL can be either internal or external.

### Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `data_location` | str | `/share/immich` | Path where Immich data is stored |
| `library_location` | str | | Path to photo/video library |
| `encoded_video_location` | str | | Path for transcoded videos (`encoded-video` folder), e.g. on a network disk |
| `TZ` | str | | Timezone (e.g., `Europe/London`) |
| `localdisks` | str | | Local drives to mount (e.g., `sda1,sdb1,MYNAS`). Add a folder after the drive to mount only that folder, e.g. `MYNAS/public` mounts only that folder, at `/mnt/MYNAS/public`. Folder mounts need an add-on version released after 2026-09-19. |
| `networkdisks` | str | | SMB shares to mount (e.g., `//SERVER/SHARE`) |
| `cifsusername` | str | | SMB username for network shares |
| `cifspassword` | str | | SMB password for network shares |
| `cifsdomain` | str | | SMB domain for network shares |
| `DB_HOSTNAME` | str | `homeassistant.local` | Database hostname |
| `DB_USERNAME` | str | `postgres` | Database username |
| `DB_PASSWORD` | str | `homeassistant` | Database password |
| `DB_DATABASE_NAME` | str | `immich` | Database name |
| `DB_PORT` | int | `5432` | Database port |
| `DB_ROOT_PASSWORD` | str | | Database root password |
| `JWT_SECRET` | str | | JWT secret for authentication |
| `DISABLE_MACHINE_LEARNING` | bool | `false` | Disable ML features (not recommended for OpenVINO variant) |
| `MACHINE_LEARNING_WORKERS` | int | `1` | Number of ML workers (can be increased with OpenVINO) |
| `MACHINE_LEARNING_WORKER_TIMEOUT` | int | `120` | ML worker timeout (seconds) |
| `VIPS_NOVECTOR` | bool | `false` | Set to `true` to export `VIPS_NOVECTOR=1` and work around aarch64 thumbnail generation issues |
| `skip_permissions_check` | bool | `false` | Skip file permissions checking |

### Example Configuration

```yaml
data_location: "/share/immich"
library_location: "/media/photos"
TZ: "Europe/London"
localdisks: "sda1,sdb1"
networkdisks: "//192.168.1.100/photos"
cifsusername: "photouser"
cifspassword: "password123"
DB_HOSTNAME: "core-mariadb"
DB_USERNAME: "immich"
DB_PASSWORD: "secure_password"
DB_DATABASE_NAME: "immich"
JWT_SECRET: "your-secret-key-here"
DISABLE_MACHINE_LEARNING: false
MACHINE_LEARNING_WORKERS: 2
MACHINE_LEARNING_WORKER_TIMEOUT: 180
```

### Mounting Drives

This addon supports mounting both local drives and remote SMB shares:

- **Local drives**: See [Mounting Local Drives in Addons](https://github.com/alexbelgium/hassio-addons/wiki/Mounting-Local-Drives-in-Addons)
- **Remote shares**: See [Mounting Remote Shares in Addons](https://github.com/alexbelgium/hassio-addons/wiki/Mounting-remote-shares-in-Addons)

#### Using a Local Disk for Immich Storage

To save Immich data to a mounted local disk:

1. Set the `localdisks` option to your drive name (e.g., `sda1`). The drive will be mounted at `/mnt/sda1`. To mount only one folder of the drive, add it after the name, e.g. `sda1/immich` mounts just that folder at `/mnt/sda1/immich`. Folder mounts need an add-on version released after 2026-09-19.
2. Set the `data_location` option to a path on the mounted drive, for example `/mnt/sda1/immich`.

Example configuration:

```yaml
localdisks: "sda1"
data_location: "/mnt/sda1/immich"
```

### Custom Scripts and Environment Variables

This addon supports custom scripts and environment variables through the `app_config` mapping:

- **Custom scripts**: See [Running Custom Scripts in Addons](https://github.com/alexbelgium/hassio-addons/wiki/Running-custom-scripts-in-Addons)
- **env_vars option**: Use the add-on `env_vars` option to pass extra environment variables (uppercase or lowercase names). See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## Security

The `DB_PASSWORD` option ships with `homeassistant`, which gives access to your Immich database if it is reachable from your network. Change it on your Postgres server, then set the same value in the add-on options. The add-on prints a warning in its startup log while the default is still set.

## Installation

The installation of this add-on is pretty straightforward and not different in
comparison to installing any other Hass.io add-on.

**Prerequisites:**
- Intel CPU or Intel GPU for OpenVINO acceleration
- AMD64 architecture (ARM not supported)
- Intel GPU drivers installed (if using Intel GPU acceleration)

**Steps:**
1. Add my add-ons repository to your home assistant instance (in supervisor addons store at top right, or click button below if you have configured my HA)
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install this add-on.
1. Click the `Save` button to store your configuration.
1. Start the add-on.
1. Check the logs of the add-on to see if everything went well.
1. Carefully configure the add-on to your preferences, see the official documentation for for that.

**Database Setup:**
Beware that you need to install a separate postgres addon to be able to connect the database. You can install the postgres addon already in my repository.
Beware to change the password BEFORE starting it ; it won't change afterwards

## Support

Create an issue on github, or ask on the [home assistant thread](https://community.home-assistant.io/t/home-assistant-addon-immich/282108/3)

[repository]: https://github.com/alexbelgium/hassio-addons


