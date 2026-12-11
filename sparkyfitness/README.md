# Home Assistant add-on: SparkyFitness

I maintain this and other Home Assistant add-ons in my free time: keeping up with upstream changes, HA changes, and testing on real hardware takes a lot of time (and some money). I use around 5-10 of my >110 addons so regularly I install test machines (and purchase some test services such as vpn) that I don't use myself to troubleshoot and improve the addons.

If this add-on saves you time or makes your setup easier, I would be very grateful for your support!

[![Buy me a coffee][donation-badge]](https://www.buymeacoffee.com/alexbelgium)
[![Donate via PayPal][paypal-badge]](https://www.paypal.com/donate/?hosted_button_id=DZFULJZTP3UQA)

## Addon informations

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fsparkyfitness%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fsparkyfitness%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fsparkyfitness%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/weekly-supelinter.yaml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/weekly-supelinter.yaml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

[donation-badge]: https://img.shields.io/badge/Buy%20me%20a%20coffee-%23d32f2f?logo=buy-me-a-coffee&style=flat&logoColor=white
[paypal-badge]: https://img.shields.io/badge/Donate%20via%20PayPal-0070BA?logo=paypal&style=flat&logoColor=white

_Thanks to everyone having starred my repo! To star it click on the image below, then it will be on top right. Thanks!_

[![Stargazers repo roster for @alexbelgium/hassio-addons](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/.github/stars2.svg)](https://github.com/alexbelgium/hassio-addons/stargazers)

![downloads evolution](https://raw.githubusercontent.com/alexbelgium/hassio-addons/master/sparkyfitness/stats.png)

## About

[SparkyFitness](https://github.com/CodeWithCJ/SparkyFitness) is a self-hosted, privacy-first alternative to MyFitnessPal, Flo, Hevy and similar apps. It tracks nutrition, exercise, body metrics and health data while keeping full control of your data on infrastructure you own.

Key features:

- **Tracking**: nutrition, exercise, hydration, body measurements, sleep and fasting, with goals, daily check-ins and long-term charts.
- **Family profiles**: multiple users and family access with granular permissions.
- **Integrations**: health and device services (including Garmin Connect, via the optional microservice), CSV import and export.
- **AI chat**: optional assistant that uses the provider of your choice.
- **MCP**: an MCP server so your own LLM tools can use your data.
- **Sign-in options**: OIDC, TOTP, passkeys and MFA.

This add-on bundles the server, the web UI, PostgreSQL 18 (or use an external database) and the optional Garmin microservice in one container. SparkyFitness is source-available under a non-commercial license, not open source: commercial use requires permission from the authors.

## Installation

1. Add this repository to your Home Assistant instance:
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
2. Install the **SparkyFitness** add-on.
3. Set `SPARKY_FITNESS_FRONTEND_URL` to the address that users and mobile apps use to reach port `3004`, e.g. `http://192.168.1.10:3004`.
4. Start the add-on and open it from the sidebar.
5. Create the first account.
6. Set `SPARKY_FITNESS_ADMIN_EMAIL` to that account's email address to get the admin panel.
7. Optionally set `SPARKY_FITNESS_DISABLE_SIGNUP: true` once everyone has an account.

The first start takes longer than usual: the database migrations run.

## Configuration

The web interface and API are also available directly on port **3004**, which is open by default (used by the mobile apps, MCP clients and OAuth callbacks).

### Options

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `env_vars` | list | `[]` | Extra environment variables passed to SparkyFitness. See the [wiki](https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2). |
| `ALLOW_PRIVATE_NETWORK_CORS` | bool | `true` | Trust browser origins that are private-network IP addresses (such as `http://192.168.1.10:8123`) and do not mark session cookies `Secure`. Needed to sign in over plain HTTP. Host names such as `homeassistant.local` are not covered; use `SPARKY_FITNESS_EXTRA_TRUSTED_ORIGINS` for those. |
| `BETTER_AUTH_SECRET` | password | *(generated)* | Signs sessions. Generated on first start, saved in `/config/secrets` and shown here. Never change it on an existing install. |
| `GARMIN_ENABLED` | bool | `false` | Run the bundled Garmin Connect microservice. |
| `SPARKY_FITNESS_ADMIN_EMAIL` | str | *(unset)* | Email of the account that gets the admin panel. |
| `SPARKY_FITNESS_API_ENCRYPTION_KEY` | password | *(generated)* | Encrypts stored provider credentials (64 hex characters). Generated on first start, saved in `/config/secrets` and shown here. Never change it on an existing install. |
| `SPARKY_FITNESS_APP_DB_PASSWORD` | password | *(generated)* | Password of the restricted `sparky_app` database role the server creates. Generated on first start, saved in `/config/secrets` and shown here. Never change it on an existing install. |
| `SPARKY_FITNESS_DB_HOST` | str | *(unset)* | Database host. Only used with `USE_EXTERNAL_DB`. |
| `SPARKY_FITNESS_DB_NAME` | str | `sparkyfitness_db` | Database name. Only used with `USE_EXTERNAL_DB`. |
| `SPARKY_FITNESS_DB_PASSWORD` | password | *(generated)* | Database owner password. With the bundled database it is generated on first start, saved in `/config/secrets` and shown here. With `USE_EXTERNAL_DB` it is required. |
| `SPARKY_FITNESS_DB_PORT` | int | `5432` | Database port. Only used with `USE_EXTERNAL_DB`. |
| `SPARKY_FITNESS_DB_USER` | str | `sparky` | Database owner role. Only used with `USE_EXTERNAL_DB`. |
| `SPARKY_FITNESS_DISABLE_SIGNUP` | bool | *(unset)* | Disable new account registration. |
| `SPARKY_FITNESS_EMAIL_FROM` | str | *(unset)* | Sender address of emails (password reset, magic links). |
| `SPARKY_FITNESS_EMAIL_HOST` | str | *(unset)* | SMTP server host. |
| `SPARKY_FITNESS_EMAIL_PASS` | password | *(unset)* | SMTP password. |
| `SPARKY_FITNESS_EMAIL_PORT` | int | *(unset)* | SMTP server port. |
| `SPARKY_FITNESS_EMAIL_SECURE` | bool | *(unset)* | Use TLS for the SMTP connection. |
| `SPARKY_FITNESS_EMAIL_USER` | str | *(unset)* | SMTP username. |
| `SPARKY_FITNESS_EXTRA_TRUSTED_ORIGINS` | str | *(unset)* | Comma-separated extra origins allowed to sign in, e.g. `http://homeassistant.local:8123`. |
| `SPARKY_FITNESS_FRONTEND_URL` | str | `http://homeassistant.local:3004` | Public address of port `3004`. Used for sign-in origin checks, emails, passkeys and OAuth callbacks. |
| `SPARKY_FITNESS_LOG_LEVEL` | list | *(unset)* | Server log level: `DEBUG`, `INFO`, `WARN`, `ERROR` or `SILENT`. |
| `TZ` | str | *(unset)* | Timezone for the container (e.g. `Europe/Paris`). |
| `USE_EXTERNAL_DB` | bool | `false` | Use an external PostgreSQL instead of the bundled one. |

### Useful env_vars

Anything else upstream supports can be added through `env_vars`. See the upstream [environment variables reference](https://github.com/CodeWithCJ/SparkyFitness/blob/main/docs/src/install/environment-variables.md). Common ones:

- `SPARKY_FITNESS_OIDC_*`: single sign-on (OIDC can also be configured in the Admin UI).
- `NGINX_RATE_LIMIT`: request rate limit of the bundled web server (default `5r/s`).
- `SPARKY_FITNESS_SIGN_IN_RATELIMIT_*`: sign-in rate limiting.
- `HTTP_PROXY`, `HTTPS_PROXY` and `NO_PROXY`: outbound proxy.
- `SPARKY_FITNESS_PUBLIC_API_DOCS`: expose the API documentation.

## Ingress and URLs

SparkyFitness has no base-path setting, and it stores uploaded image paths as `/uploads/...` in its database, so the add-on cannot simply rewrite its JavaScript. Instead, an nginx proxy in front of the upstream web server rewrites the HTML onto the ingress path and injects a small script that runs before the app. The script strips the ingress prefix from the address the app's router reads and adds it to every same-origin request, link and navigation. The proxy also presents ingress requests to the server as coming from `SPARKY_FITNESS_FRONTEND_URL` (they are already authenticated by Home Assistant), keeps session cookies on the ingress path, and disables the upstream progressive web app service worker, which would otherwise register on Home Assistant's own origin.

Consequences worth knowing:

- The app's address is rewritten inside the panel frame, so reloading the frame with the browser (rather than reopening it from the sidebar) shows Home Assistant instead of SparkyFitness.
- The mobile apps, MCP clients, passkeys, magic-link emails and the OAuth callbacks of the provider integrations use `SPARKY_FITNESS_FRONTEND_URL`. Connect those over the direct URL (port `3004`), not ingress.
- Opening SparkyFitness by LAN IP address works because of `ALLOW_PRIVATE_NETWORK_CORS`.
- An `https://` `SPARKY_FITNESS_FRONTEND_URL` together with `ALLOW_PRIVATE_NETWORK_CORS: false` makes cookies `Secure`, which breaks ingress when Home Assistant is served over plain HTTP.
- Browsers do not separate cookies by port. If the direct URL and Home Assistant share a hostname (for example both on `homeassistant.local`), a session opened on the direct URL is also sent to the panel, and logging out in the panel can leave you signed in as that direct-URL user. Log out of the direct URL in the same browser, or reach it under a different hostname (such as the IP address).

## Database

The bundled PostgreSQL 18 stores its data in `/config/postgres`. `backup: cold` means the add-on is stopped during Home Assistant backups so the database files are consistent.

To use an external database, enable `USE_EXTERNAL_DB` and set `SPARKY_FITNESS_DB_HOST` and `SPARKY_FITNESS_DB_PASSWORD` (and the port, name and user if they differ from the defaults). It needs PostgreSQL 15 or later, and the database must already exist, owned by `SPARKY_FITNESS_DB_USER` (for example `CREATE DATABASE sparkyfitness_db OWNER sparky;`): the add-on does not create it. That owner role needs `CREATEROLE` to create the `sparky_app` role, plus `CREATEDB` and `pg_signal_backend` (`GRANT pg_signal_backend TO <user>;`) for Admin > Backup restores. A superuser has all of these. See the upstream [external database guide](https://github.com/CodeWithCJ/SparkyFitness/blob/v1.13.2/docs/src/install/external-database.md).

Switching between the bundled and an external database does not migrate data. Use SparkyFitness' own backup and restore (Admin, Backup) to move it.

## Garmin Connect

Set `GARMIN_ENABLED` to `true` to run the upstream Garmin Connect microservice inside the add-on, on `127.0.0.1:8000`. SparkyFitness reaches it there automatically. It is off by default.

## Data

Everything persistent lives in the add-on's own configuration folder, `/addon_configs/<repository_id>_sparkyfitness`, browsable with the Filebrowser add-on:

- `postgres`: the bundled database.
- `uploads`: uploaded images.
- `backup`: SparkyFitness backups.
- `secrets`: generated secrets. Keep them: without the encryption key and auth secret an existing database cannot be used.

## Support

- [SparkyFitness upstream project](https://github.com/CodeWithCJ/SparkyFitness)
- [Add-on repository issues](https://github.com/alexbelgium/hassio-addons/issues)
