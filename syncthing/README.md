<p align="center">
  <img src="logo.png" alt="Syncthing logo" width="360">
</p>

# Home Assistant add-on: Syncthing

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fsyncthing%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fsyncthing%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Fsyncthing%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/lint.yml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/lint.yml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

## About

[Syncthing](https://syncthing.net) keeps folders the same on several devices, directly between them and encrypted, without a cloud account.

- The web interface opens in Home Assistant (ingress).
- It can sync folders on local disks and network shares, with the `localdisks` and `networkdisks` options.
- It follows the newest upstream release, **release candidates included**.

This add-on is based on the official image [syncthing/syncthing](https://hub.docker.com/r/syncthing/syncthing).

**Syncthing is not a backup.** A file deleted or damaged on one device is deleted or damaged on the others. Turn on **File Versioning** in the folder settings to keep old copies.

## Installation

1. Add my add-ons repository to your Home Assistant instance (in the add-on store at top right, or click the button below if you have configured My Home Assistant).
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install **Syncthing**, set the options below, then start the add-on.
1. Open the web interface from the sidebar or the add-on page.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `PUID` / `PGID` | `0` / `0` | User and group that Syncthing runs as. They must be able to read and write every synced folder. |
| `TZ` | | Time zone, for example `Europe/Paris`. |
| `localdisks` | | Local disks to mount, separated by commas: hardware name, label or UUID, for example `sda1,NAS`. `NAS` is then at `/mnt/NAS`, or at `/share/NAS` if that folder already exists. Add a folder to mount only that one, for example `NAS/photos`. |
| `networkdisks` | | SMB or NFS shares to mount, separated by commas, for example `//192.168.1.10/NAS`. This one is also at `/mnt/NAS`. |
| `cifsusername`, `cifspassword`, `cifsdomain` | | Account for the SMB shares, the same for all. |
| `env_vars` | | Other [environment variables](https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2), as a list of `name` and `value`. |

Protection mode must be off to mount disks or shares. More help: [local disks](https://github.com/alexbelgium/hassio-addons/wiki/Mounting-Local-Drives-in-Addons), [network shares](https://github.com/alexbelgium/hassio-addons/wiki/Mounting-remote-shares-in-Addons).

Example, for a disk labelled `NAS`:

```yaml
PUID: 0
PGID: 0
localdisks: NAS
```

## Add folders

In the web interface, choose **Add Folder** and enter the **Folder Path** as the add-on sees it:

- `/mnt/NAS/photos` for a mounted disk or share
- `/share/...` and `/media/...` for the Home Assistant folders

A path that starts with `~/` is in `/share/syncthing`.

If a disk or share is not mounted, its folders show "folder path missing" or "folder marker missing" and stop syncing. Nothing is deleted on the other devices. When a mount fails, for example because of a wrong password, the add-on can also stop: the log gives the reason. Restart the add-on once the disk or the server is back.

Changes made on a **network share** by another computer are not signalled to Syncthing. It finds them at its next full scan, every hour by default. Lower **Full Rescan Interval** in the folder's advanced settings, or run Syncthing on the NAS itself.

## Connect devices

Add the other device with its ID (**Actions → Show ID**). Devices normally find each other through the public Syncthing discovery servers. Local discovery does not work from an add-on, because Docker does not pass the broadcasts.

To connect directly on your network, edit the device, open **Advanced**, and replace `dynamic` with its address:

- in this add-on, the address of the other device: `tcp://192.168.1.20:22000`
- on the other device, the address of Home Assistant: `tcp://192.168.1.5:22000`

One of the two is enough. If the page shows the connection as **Relay**, it goes through a public relay and is slow.

## Security and privacy

- Anyone who opens the web interface can read and change every folder the add-on can reach. Its port, 8384, is not open on your network by default. Before you open it in the add-on's network settings, set a user and password in **Actions → Settings → GUI**. Ingress then asks for them too.
- Syncthing shows a warning about a missing password, because other add-ons can reach port 8384 inside Home Assistant. A password removes it.
- Anonymous usage reporting is always on in release candidates. Upstream does not let you turn it off in those versions.

## Backups

Home Assistant backups contain the settings, the device keys and the index, not the synced files. The add-on stops during its backup.

## Support

Create an issue on [github](https://github.com/alexbelgium/hassio-addons/issues).
