## 35.0.4.1 (2026-12-22)

- Fix: the `Full_Text_Search` option never installed anything. If it is on, the three Nextcloud apps are now installed and set up for your Elasticsearch server
- Fix: `enable_thumbnails: false` did not turn thumbnails off
- Fix: a domain removed from `trusted_domains` stayed trusted if the list had more than four. If the option is set, it now replaces all the trusted domains except the first two (0 and 1), **including those added by hand**. Its example value is ignored

## 35.0.4 (2026-12-12)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 35.0.3.1 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- Fix vulnerability https://github.com/alexbelgium/hassio-addons/issues/3301 @da-anda

## 35.0.3 (2026-11-14)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 35.0.2.2 (09-11-2026)
- Startup: no longer runs the "Unknown error detected, auto-repair" sequence on every start when the Nextcloud name was customized in theming; any `<name> <version>` output of `occ -V` is now treated as installed (#3228).

## 35.0.2.1 (22-10-2026)
- Local disks: when `localdisks` is set in the environment (for example added to `env_vars`) but not as the addon's own option, the startup log now says so instead of skipping the mount silently (#3129).
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- chore(nextcloud): trigger rebuild to pull upstream PHP 8.5.12 security patch (PHP2Shell fix)
 
## 35.0.2 (2026-10-16)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
 
## 35.0.1 (2026-09-26)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 35.0.0 (2026-09-19)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
 
## 34.0.4 (2026-09-12)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 34.0.3 (2026-08-13)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
 
## 34.0.2 (2026-07-25)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
 
## 34.0.1 (2026-06-27)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
 
## 34.0.0 (2026-06-11)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 33.0.5 (2026-06-05)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 33.0.4 (2026-05-30)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 33.0.3 (2026-05-02)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 33.0.2 (2026-04-04)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 33.0.1 (2026-03-28)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 33.0.0 (2026-02-21)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 32.0.6 (2026-02-14)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 32.0.5-2 (18-01-2026)
- Minor bugs fixed

## 32.0.5 (2026-01-17)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 32.0.4 (2026-01-16)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 32.0.3-2 (2026-01-06)
- Minor bugs fixed

## 32.0.3 (2025-12-13)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 32.0.2-2 (2025-11-25)
- Minor bugs fixed

## 32.0.2 (2025-11-22)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "32.0.1" (2025-10-25)
- Minor bugs fixed

## 32.0.1 (2025-10-25)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 32.0.0 (2025-10-04)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.9 (2025-09-13)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 31.0.8-2 (2025-09-09)
- Removed pdfannotate

## 31.0.8 (2025-08-16)
- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
## 31.0.7 (2025-07-12)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.6-2 (2025-07-06)

- Increase timeout to 600s

## 31.0.6 (2025-06-13)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.5 (2025-05-17)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.4-3 (2025-05-15)

- Minor bugs fixed

## 31.0.4-2 (2025-05-15)

- Disable upload file limits

## 31.0.4 (2025-04-19)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.2-2 (2025-03-23)

- Fix permissions check

## 31.0.2 (2025-03-22)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.1 (2025-03-15)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 31.0.0-2 (2025-03-13)

- New option : skip_permissions_check to skip permissions check

## 31.0.0 (2025-03-01)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 30.0.6 (2025-02-15)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 30.0.5 (2025-01-18)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 30.0.4 (2024-12-14)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 30.0.3 (2024-12-07)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- Use /app_configs for config.yaml and nextcloud-ocr.sh to backup them with nextcloud
- Use /config/data as default folder instead of /config/data for initial set-up

## 30.0.2 (2024-11-09)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 30.0.1 (2024-10-19)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 30.0.0 (2024-09-28)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.7 (2024-09-14)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.6 (2024-09-07)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.5 (2024-08-24)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.4-4 (2024-08-23)

- Minor bugs fixed

## 29.0.4-3 (2024-08-22)

- Minor bugs fixed

## 29.0.4-2 (2024-08-21)

- Minor bugs fixed

## 29.0.4 (2024-07-27)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.3 (2024-06-29)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.2-3 (2024-06-25)

- Fix "cannot enable app"

## 29.0.2-2 (2024-06-12)

- Fix https://github.com/alexbelgium/hassio-addons/issues/1429

## 29.0.2 (2024-06-08)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.1 (2024-06-01)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 29.0.0 (2024-04-27)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)
- Add preview support for BMP GIF HEIC JPEG Krita PNG XBitmap
- Checks if maintenance_window_start is set, or use 1 as default which corresponds to 1-5 am (https://docs.nextcloud.com/server/28/admin_manual/configuration_server/background_jobs_configuration.html#maintenance-window-start)

## 28.0.4 (2024-03-30)

- Update to latest version from linuxserver/docker-nextcloud (changelog : https://github.com/linuxserver/docker-nextcloud/releases)

## 28.0.3 (2024-03-02)

- Update to latest version from linuxserver/docker-nextcloud

## 28.0.2 (2024-02-02)

- Update to latest version from linuxserver/docker-nextcloud

## 28.0.1-6 (2024-01-14)

- Minor bugs fixed

## 28.0.1-5 (2024-01-14)

- Minor bugs fixed

## 28.0.1-4 (2024-01-12)

- Fix : webui won't start https://github.com/alexbelgium/hassio-addons/issues/1170 https://github.com/alexbelgium/hassio-addons/issues/1171

## 28.0.1-3 (2024-01-10)

- Tentative fix : https://github.com/alexbelgium/hassio-addons/issues/1170

## 28.0.1-2 (2024-01-07)

- Minor bugs fixed
- Fix : js not found https://github.com/alexbelgium/hassio-addons/issues/1158

## 28.0.1 (2023-12-30)

- Update to latest version from linuxserver/docker-nextcloud

## 28.0.0 (2023-12-16)

- Update to latest version from linuxserver/docker-nextcloud

## 27.1.4-6 (2023-12-07)

- Crond output redirected to addon logs https://github.com/alexbelgium/hassio-addons/issues/1111

## 27.1.4-5 (2023-12-01)

- Minor bugs fixed
- Feat : optional configuration of thumbnails generation (enable_thumbnails ; enabled by default) thanks @LuckyTriple7

## 27.1.4 (2023-11-25)

- Update to latest version from linuxserver/docker-nextcloud

## 27.1.3 (2023-11-03)

- Minor bugs fixed

## 27.1.2-3 (2023-10-16)

- Minor bugs fixed
- Feat : optional configuration of php (env_memory_limit ; env_post_max_size ; env_upload_max_filesize)

## 27.1.2-2 (2023-10-07)

- Minor bugs fixed
- Fix : cannot write in data folder

## 27.1.2 (2023-10-07)

- Update to latest version from linuxserver/docker-nextcloud
- Increase start timer

## 27.1.1-3 (2023-09-24)

- Automatic disable maintenance

## 27.1.1-2 (2023-09-24)

- Minor bugs fixed

## 27.1.1 (2023-09-23)

- Update to latest version from linuxserver/docker-nextcloud

## 27.0.2-10 (2023-09-06)

- Minor bugs fixed

## 27.0.2-9 (2023-09-06)

- Minor bugs fixed

## 27.0.2-4 (2023-09-05)

- Minor bugs fixed
- Fit : new variable "default_phone_region" https://github.com/alexbelgium/hassio-addons/issues/981

## 27.0.2-3 (2023-08-24)

- Fix : healthcheck timeouts @https://github.com/alexbelgium/hassio-addons/issues/956
- Fix : nginx timeouts

## 27.0.2-2 (2023-08-22)

- Minor bugs fixed
- Fix typo in nextcloud nginx_addition #950 @chocomega

## 27.0.2 (2023-08-19)

- Update to latest version from linuxserver/docker-nextcloud

## 27.0.2 (2023-08-12)

- Update to latest version from linuxserver/docker-nextcloud

## 27.0.1-7 (2023-07-22)

- Minor bugs fixed
- &#9888; MAJOR BREAKING CHANGE:
  - Code rewrite due in upstream logic change https://info.linuxserver.io/issues/2023-06-25-nextcloud
  - Please backup before updating
  - If you have not upgraded to v27 with web interface before updating IT WILL STOP WORKING !
- Increase timeouts for larger uploads
- Feat : disable_updates will now only disable app updates, not nextcloud's
- Feat : disable_updates_nextcloud will disable nextcloud updates which can lead to significant issues
- Force nextcloud app automatic update with addon

## 27.0.0 (2023-06-17)

- Update to latest version from linuxserver/docker-nextcloud
- Automatically attempts to disable maintenance mode on start

## 26.0.2 (2023-05-27)

- Update to latest version from linuxserver/docker-nextcloud

## 26.0.1-5 (2023-05-26)

- Minor bugs fixed
- Feat : cifsdomain added
- Feat : Align max upload size to 8192M https://github.com/alexbelgium/hassio-addons/issues/846

## 26.0.1-3 (2023-05-02)

- Minor bugs fixed
- Add renderD128 to devices https://github.com/alexbelgium/hassio-addons/pull/820

## 26.0.1-2 (2023-04-30)

- Minor bugs fixed
- Chmod only data folder subdirectories https://github.com/alexbelgium/hassio-addons/issues/818

## 26.0.1 (2023-04-29)

- Update to latest version from linuxserver/docker-nextcloud

## 26.0.0-17 (2023-04-11)

- Minor bugs fixed
- Automatic app updates

## 26.0.0-16 (2023-04-11)

- Minor bugs fixed

## 26.0.0-15 (2023-04-11)

- Minor bugs fixed

## 26.0.0-14 (2023-04-11)

- Minor bugs fixed
- Implement check_data_directory_permissions for data folders in mounted drives

## 26.0.0-12 (2023-04-02)

- Minor bugs fixed
- &#9888; WARNING : please read warning on previous versions before updating
- Prevent downgrades, and instead reinstall the correct version
- Improve PUID/PGID code setting, and avoid minor issues

## 26.0.0-9_updater (2023-04-01)

- Minor bugs fixed
- &#9888; WARNING : PLEASE BACKUP NEXTCLOUD & MARIADB ADDONS BEFORE UPDATING !
- &#9888; WARNING : Enables by default updater at addon start; you can disable it with the option "disable_updates"
- Improved updater code
- Autocorrection of permission errors in data directory

## 26.0.0-4 (2023-03-26)

- Minor bugs fixed
- Fix : solve AGAIN spam of healthcheck in logs

## 26.0.0-3 (2023-03-26)

- Minor bugs fixed
- Fix : bug in launcher script status detector if data is in a mounted directory

## 26.0.0-2 (2023-03-26)

- Minor bugs fixed
- Fix : connection with desktop client https://github.com/alexbelgium/hassio-addons/issues/771
- Improve : status check code https://github.com/alexbelgium/hassio-addons/issues/768
- Fix : reinstallation code https://github.com/alexbelgium/hassio-addons/issues/764

## 26.0.0 (2023-03-24)

- Update to latest version from linuxserver/docker-nextcloud
- auto_update boolean option : automatically updates the nextcloud instance with the container version

## 25.0.5-14 (2023-03-23)

- Minor bugs fixed
- Revert version number to align with container

## 25.0.4-11 (2023-03-22)

- Minor bugs fixed
- Implemented safety check that reinstalls nextcloud if issue detected https://github.com/alexbelgium/hassio-addons/issues/764
- Implemented healthcheck
- Redirect crond errors to addon logs https://github.com/alexbelgium/hassio-addons/issues/752
- Improve elasticsearch integration
- Links nginx & php logs with addon logs
- Optimized nginx code to remove server error messages
- Allows calling directly occ instead of needing full path
- Corrected elastisearch server definition and test

## 25.0.4 (2023-02-25)

- Update to latest version from linuxserver/docker-nextcloud

## 25.0.3 (2023-02-12)

- WARNING! : this is a major code update. Make sure to have a full update of /config, /share and your nextcloud addon before updating. I take no responsibility for lost data!
- Update to latest version from linuxserver/docker-nextcloud
- WARNING : update to supervisor 2022.11 before installing

## 25.0.0 (2022-10-20)

- Update to latest version from linuxserver/docker-nextcloud

## 24.0.6 (2022-10-08)

- Update to latest version from linuxserver/docker-nextcloud

## 24.0.5 (2022-09-09)

- Update to latest version from linuxserver/docker-nextcloud

## 24.0.4 (2022-08-13)

- Update to latest version from linuxserver/docker-nextcloud
- Allow installation of custom apk files with parameter "additional_apps"

## 24.0.3 (2022-07-19)

- Update to latest version from linuxserver/docker-nextcloud

## 24.0.2 (2022-06-21)

- Update to latest version from linuxserver/docker-nextcloud

## 24.0.1 (2022-05-24)

- Update to latest version from linuxserver/docker-nextcloud

## 23.0.4 (2022-04-22)

- Update to latest version from linuxserver/docker-nextcloud
- Fix : correct bug preventing start
- Add codenotary sign

## 23.0.3 (2022-03-22)

- Update to latest version from linuxserver/docker-nextcloud

## 23.0.2 (2022-02-16)

- Update to latest version from linuxserver/docker-nextcloud
- Automatic mount of local and smb mounts (see readme)
- New "Data directory" option that allows to define the folder where data are stored
- Provides MariaDB addon information to use it as database on first installation
- MultiOCR: in OCRLANG field use comma separated value. Ex: fra,deu
- Max file size increased to 10Go
- New standardized logic for Dockerfile build and packages installation

## 23.0.0 (2021-11-30)

- Update to latest version from linuxserver/docker-nextcloud

## 22.2.3 (2021-11-16)

- Update to latest version from linuxserver/docker-nextcloud

## 22.2.2 (2021-11-13)

- Update to latest version from linuxserver/docker-nextcloud
- Repaired use own certs
- Repaired increment of trusted domains
- Repaired setting OCR language
- New optional config : enable elasticsearch (requires to run in parallel elasticsearch addon)
- Repaired default data setting in /config/data

## 22.2.0 (2021-10-02)

- Update to latest version from linuxserver/docker-nextcloud
- Faster reboot by only chowning files if user change
- BREAKING CHANGE : comma separated domains instead of list
- Allow usage of own certificates
- OCR fixed
- glibc compatibility added

## 22.1.1 (2021-08-31)

- Update to latest version from linuxserver/docker-nextcloud

## 22.1.0 (2021-08-07)

- Update to latest version from linuxserver/docker-nextcloud

## 22.0.0 (2021-07-07)

- Update to latest version from linuxserver/docker-nextcloud

## 21.0.3 (2021-07-02)

- Update to latest version from linuxserver/docker-nextcloud

## 21.0.2 (2021-05-20)

- Update to latest version from linuxserver/docker-nextcloud

## 21.0.1

- Update to latest version from linuxserver/docker-nextcloud

## 21.0.0

- Update to latest version from linuxserver/docker-nextcloud
- Enables PUID/PGID options
