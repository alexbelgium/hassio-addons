<p align="center">
  <img src="logo.png" alt="Rsync Backup logo" width="360">
</p>

# Home Assistant add-on: Rsync Backup

![Version](https://img.shields.io/badge/dynamic/yaml?label=Version&query=%24.version&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Frsync_backup%2Fconfig.yaml)
![Ingress](https://img.shields.io/badge/dynamic/yaml?label=Ingress&query=%24.ingress&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Frsync_backup%2Fconfig.yaml)
![Arch](https://img.shields.io/badge/dynamic/yaml?color=success&label=Arch&query=%24.arch&url=https%3A%2F%2Fraw.githubusercontent.com%2Falexbelgium%2Fhassio-addons%2Fmaster%2Frsync_backup%2Fconfig.yaml)

[![Codacy Badge](https://app.codacy.com/project/badge/Grade/9c6cf10bdbba45ecb202d7f579b5be0e)](https://www.codacy.com/gh/alexbelgium/hassio-addons/dashboard?utm_source=github.com&utm_medium=referral&utm_content=alexbelgium/hassio-addons&utm_campaign=Badge_Grade)
[![GitHub Super-Linter](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/lint.yml?label=Lint%20code%20base)](https://github.com/alexbelgium/hassio-addons/actions/workflows/lint.yml)
[![Builder](https://img.shields.io/github/actions/workflow/status/alexbelgium/hassio-addons/onpush_builder.yaml?label=Builder)](https://github.com/alexbelgium/hassio-addons/actions/workflows/onpush_builder.yaml)

## About

Copies folders from one disk to another with rsync, for example from `/mnt/NAS` to `/mnt/BACKUP`.

- Several jobs, each with its own page, source, destination, folders and schedule: for example some folders to one backup disk and some to another.
- A page in Home Assistant (ingress) to choose the folders and the schedule, start a backup, follow it and read the logs.
- Files deleted or replaced since the last backup are moved to `_deleted/<date>/<folder>` on the backup disk, not erased. Each job has its own copy options to change this.
- A folder that is empty or missing in the source is skipped, and nothing is copied if the destination is on the system disk. A disk that did not mount can't empty your backup or fill Home Assistant's disk.
- No database: the settings are in one `config.yaml` file and the history is the logs.

## Installation

1. Add my add-ons repository to your Home Assistant instance (in the add-on store at top right, or click the button below if you have configured My Home Assistant).
   [![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Falexbelgium%2Fhassio-addons)
1. Install **Rsync Backup**, set the disks in the options below, turn off protection mode, then start the add-on.
1. Open the page, tick the folders and choose the days. **Preview changes** lists what would change and copies nothing.

## Configuration

Add-on options, only to mount the disks:

| Option | Description |
| --- | --- |
| `localdisks` | Local disks to mount, separated by commas: hardware name, label or UUID, for example `NAS,BACKUP`. `NAS` is then at `/mnt/NAS`, or at `/share/NAS` if that folder already exists. |
| `networkdisks` | SMB or NFS shares to mount, separated by commas, for example `//192.168.1.10/NAS`. This one is also at `/mnt/NAS`. |
| `cifsusername`, `cifspassword`, `cifsdomain` | Account for the SMB shares, the same for all. |
| `TZ` | Time zone of the schedule, for example `Europe/Paris`. By default, the one of Home Assistant. |
| `env_vars` | Other [environment variables](https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2), as a list of `name` and `value`. |

More help: [local disks](https://github.com/alexbelgium/hassio-addons/wiki/Mounting-Local-Drives-in-Addons), [network shares](https://github.com/alexbelgium/hassio-addons/wiki/Mounting-remote-shares-in-Addons).

Everything else is set in the page. It is saved in `config.yaml`, in the add-on's folder in `/app_configs`, which you can also edit by hand. Changes apply without a restart:

```yaml
jobs:
  - name: Backup
    source: /mnt/NAS
    destination: /mnt/BACKUP
    folders:
      - Photos
      - nextcloud
    exclude:
      - Photos/cache
    schedule:
      days: [mon, thu]
      time: "03:00"
    run_at_start: false
    keep_deleted_days: 0
  - name: Second disk
    source: /mnt/NAS
    destination: /mnt/BACKUP2
    folders:
      - Documents
    schedule:
      days: [sun]
```

- Only one job runs at a time. A job that is due waits for the other one to finish.
- Two jobs can't copy to the same folder or back to each other, because each would delete the files of the other. Jobs with the same destination share its `_deleted` folder, and the longest `keep_deleted_days` applies to it. When you delete the job with the longest one or change its destination, the next one applies, also to the older files.
- Rename a job in the page, so that it keeps its logs.
- `folders` also accepts a folder inside another one, such as `Documents/work`. The page lists it once it is in the file.
- `exclude` lists files and folders to leave out, as paths from the source. **Exclude** in the page fills it. These are exact names, `*` is not a wildcard.
- `options` are the rsync options ticked under **Copy options** in the page. Without this setting, a job uses the standard ones, the same as `rsync -a -H --delete --backup`. Without `backup`, files that were deleted or replaced are erased for good.
- `keep_deleted_days` removes the older folders of `_deleted` after each backup without errors, **for good**. `0` keeps them all, so check the free space from time to time.

## Good to know

- A backup looks up the name, size and date of every file on both disks, even when nothing changed. On a hard disk with many files this takes a while, and much longer if another program is using the disk, such as Syncthing during a scan.
- The memory shown by Home Assistant grows during a backup with many files. Most of it is the cache in which Linux keeps the details of the files it looked up, and Linux frees it when another program needs it.
- To restore a file, copy it back from the backup disk, or from `_deleted` for an earlier version.
- The copy keeps owners, permissions and dates when the backup disk has a Linux file system such as ext4. On exFAT, NTFS or an SMB share, rsync can report errors because it can't set them: untick the owner, group and permissions in **Copy options**.
- The backup must go to another disk than Home Assistant's own, so not to a plain folder of `/share` or `/media`.
- Unticking a folder stops its backup, and so does unticking a file or a folder inside it. The existing copy stays: delete it on the backup disk to free the space.
- New files are copied, also in a folder where you unticked others. A file that you unticked is copied again if you rename it.
- The page works only from Home Assistant. There is no other port.
- The last 60 logs of each job are kept in `logs/<job>`, next to `config.yaml`.

## Support

Create an issue on [github](https://github.com/alexbelgium/hassio-addons/issues).
