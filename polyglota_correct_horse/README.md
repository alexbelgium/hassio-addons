<p align="center">
  <img src="logo.png" alt="polyglota correct horse logo" width="180">
</p>

# Home Assistant add-on: polyglota correct horse

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fpolyglota_correct_horse%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fpolyglota_correct_horse%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fpolyglota_correct_horse%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/lint.yml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/lint.yml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

A passphrase generator based on [XKCD 936](https://xkcd.com/936/) ("correct horse battery staple"), with word lists in 22 languages.

Your browser makes the passphrases. They are never sent to Home Assistant, logged or stored.

## About

- Pick from 25 word lists, mix languages in one passphrase, or import your own `.txt` list.
- Choose the number of words, the separator, capitals and symbols, or use the math style.
- See the entropy of your settings and how long it would take to try all combinations.
- Copy the passphrases or download them as `.txt`, then open your password manager from the same page.
- Mix in numbers from random.org if you want a second source of randomness.

This add-on uses the image published by [polyglota-correct-horse](https://github.com/ToledoEM/polyglota-correct-horse).

## Installation

1. Add my add-ons repository to your Home Assistant instance (in the add-on store at top right, or click the button below if you have configured My Home Assistant).
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install **polyglota correct horse** and start it.
1. Open it from the sidebar. It opens no port, and you use your Home Assistant login.

## Configuration

It works without any configuration. Both options are optional, so Home Assistant hides them until you turn on "Show unused optional configuration options".

| Option | Description |
| --- | --- |
| `random_org_api_key` | A key from [api.random.org](https://api.random.org), shared by everyone who opens the app. Without it, the app asks each user for a key when they turn on random.org. |
| `password_manager_url` | Default address of the button that opens your password manager, for example your Vaultwarden. It must start with `http://` or `https://`. |

This add-on has no `env_vars` option and does not run custom scripts.

## Support

Create an issue on [github](https://github.com/alexbelgium/hassio-addons/issues) and tag @ToledoEM

- [Upstream project](https://github.com/ToledoEM/polyglota-correct-horse)
- [Documentation](https://toledoem.github.io/polyglota-correct-horse/)
