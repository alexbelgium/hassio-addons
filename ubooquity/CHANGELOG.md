## 3.1.0.3 (2026-12-23)

- The library port (2205) now also answers on IPv6, when the host has it. The admin port stays on IPv4 only. Connections to the IPv6 address of Home Assistant were refused before

## 3.1.0.2 (2026-12-22)

- Fix the first start: the settings file is created before the scripts that read it, so the chosen theme is applied, and the default library folders in `/share/ubooquity` are created
- Folders were created with quotes in their name, so missing library folders were never made. The owner of existing library folders is not changed

 
## 3.1.0.1 (2026-12-13)
- ⚠ Configuration moved from `/homeassistant/addons_config/ubooquity` to this app's own config folder (`/app_configs/xxx-ubooquity`), which is included in the app's backups. The files are copied at first start; nothing is overwritten and the old folder is left unchanged (#3328)
- The Home Assistant config folder is now mounted read-only (still used for `!secret`)

- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 3.1.0 (2025-08-23)
- Update to latest version from linuxserver/docker-ubooquity (changelog : https://github.com/linuxserver/docker-ubooquity/releases)

## 2.1.5 (2024-10-19)
- Update to latest version from linuxserver/docker-ubooquity (changelog : https://github.com/linuxserver/docker-ubooquity/releases)

## 2.1.4 (2024-09-21)
- Update to latest version from linuxserver/docker-ubooquity (changelog : https://github.com/linuxserver/docker-ubooquity/releases)
- Arm32v7 discontinued by linuxserver, latest working version pinned
- Feat : cifsdomain added
- WARNING : update to supervisor 2022.11 before installing
- Add codenotary sign
- New standardized logic for Dockerfile build and packages installation
- SMB : accepts several disks separated by commas mounted in /mnt/$sharename
- Add local drives mounts : used localdisks with the text "sda1, sdb1" according to your needs
- Add ssl
- Correct custom ui

## 2.1.2-ls63

- Update to latest version from linuxserver/docker-ubooquity

## 2.1.2-ls62

- Update to latest version from linuxserver/docker-ubooquity

## 2.1.2-ls61

- Update to latest version from linuxserver/docker-ubooquity

## 2.1.2-ls60

- Update to latest version from linuxserver/docker-ubooquity

## 2.1.2-ls59

- Update to latest version from linuxserver/docker-ubooquity
- Allow custom themes : comixology

## 2.1.2-ls58

- Update to latest version from linuxserver/docker-ubooquity
- Enables PUID/PGID options
- Addition of possibility to mount smb
