<p align="center">
  <img src="logo.png" alt="Donut Sync logo" width="128">
</p>

# Home Assistant add-on: Donut Sync

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fdonut_sync%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fdonut_sync%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/lint.yml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/lint.yml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

## About

[Donut Sync](https://donutbrowser.com/docs/self-hosting) is the sync server of [Donut Browser](https://donutbrowser.com), an open-source anti-detect browser. It keeps profiles, proxies, VPNs, groups and extensions the same on all your devices.

- It needs an **S3-compatible bucket**: Cloudflare R2, Backblaze B2, AWS S3, or an S3 server on your own network. The add-on does not include one.
- All synced data is in that bucket, not in the add-on, so **Home Assistant backups do not contain your profiles**.
- It has no web page. You connect to it from the Donut Browser app.

This add-on is based on the image [donutbrowser/donut-sync](https://hub.docker.com/r/donutbrowser/donut-sync).

## Installation

1. Add my add-ons repository to your Home Assistant instance (in the add-on store at top right, or click the button below if you have configured My Home Assistant).
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install **Donut Sync**.
1. Fill in the options below, then start the add-on.
1. Check the log. It says `Donut Sync service running on port 3929` once the storage answers.

## Configuration

Set `SYNC_TOKEN`, `SYNC_PUBLIC_URL`, or both. Home Assistant hides empty optional options until you turn on "Show unused optional configuration options".

| Option | Required | Default | Description |
| --- | --- | --- | --- |
| `SYNC_TOKEN` | This or `SYNC_PUBLIC_URL` | | Secret that Donut Browser sends while signed out. At least 24 characters: make one with `openssl rand -hex 32`. Anyone who has it can read and change the whole bucket. |
| `SYNC_PUBLIC_URL` | This or `SYNC_TOKEN` | | Exact address that people enter in Donut Browser. It lets paid Donut accounts sync while signed in. The add-on must then reach `https://api.donutbrowser.com`. |
| `S3_ENDPOINT` | Yes | | Address of the S3 storage, as the add-on reaches it. Also needed for AWS, for example `https://s3.us-east-1.amazonaws.com`. |
| `S3_PUBLIC_ENDPOINT` | No | `S3_ENDPOINT` | Address of the S3 storage, as **your devices** reach it. Set it when they cannot open `S3_ENDPOINT`. |
| `S3_REGION` | Yes | `us-east-1` | Storage region. Use `auto` for Cloudflare R2. |
| `S3_ACCESS_KEY_ID` | Yes | | Access key. |
| `S3_SECRET_ACCESS_KEY` | Yes | | Secret key. |
| `S3_BUCKET` | Yes | `donut-sync` | Bucket name. If it does not exist, the server tries to create it, which needs a key with that permission. With a cloud provider, create it first. |
| `S3_FORCE_PATH_STYLE` | Yes | `true` | Turn it off for AWS S3. Keep it on for R2 and most other storage. |
| `env_vars` | No | | Other [variables of the server](https://donutbrowser.com/docs/self-hosting), such as `SYNC_AT_REST_KEY`, as a list of `name` and `value`. |

Example with Cloudflare R2:

```yaml
SYNC_TOKEN: a-long-random-secret-of-24-characters-or-more
S3_ENDPOINT: https://<account-id>.r2.cloudflarestorage.com
S3_REGION: auto
S3_ACCESS_KEY_ID: your-access-key
S3_SECRET_ACCESS_KEY: your-secret-key
S3_BUCKET: donut-sync
S3_FORCE_PATH_STYLE: true
```

## Connect Donut Browser

While signed out, open **Account → Self-hosted** and enter:

- **Server URL**: `http://<your Home Assistant address>:3929` (or the port you chose in the add-on's network settings)
- **Sync Token**: the value of `SYNC_TOKEN`

Select **Test connection**, save, then turn on sync for your profiles.

The token travels in clear text over plain HTTP. To use the server from outside your home network, put it behind a reverse proxy with HTTPS. Do not open port 3929 on your router. Your devices also send files straight to the storage, so `S3_PUBLIC_ENDPOINT` must then be an HTTPS address that they can reach too.

## Troubleshooting

- **The connection test passes, but files fail to upload**: your devices cannot open the storage address. Compare the `storageEndpoint` shown at `http://<your Home Assistant address>:3929/readyz` with what your device can reach, then set `S3_PUBLIC_ENDPOINT`.
- **The log repeats "Next try in 30 seconds"**: the line above it gives the reason, such as a missing option or storage that does not answer.

More help is in the [self-hosting guide](https://donutbrowser.com/docs/self-hosting).

## Support

Create an issue on [github](https://github.com/alexbelgium/hassio-addons/issues) and tag @zhom, the developer of Donut Browser.
