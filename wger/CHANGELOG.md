## 2.8.0.4 (2026-12-23)

- Lower CPU use at idle (from about 4% of a core to 0.3%): wger now runs on its production server, gunicorn, instead of Django's development server. To go back, set `WGER_USE_GUNICORN` to `False` in `env_vars`

## 2.8.0.3 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from wger/server
- Upstream tag : 2.8.0-dev.6
 
## 2.8.0.2 (2026-11-08)
- Update to latest version from wger/server
- Upstream tag : 2.8.0-dev.5
 
## 2.8.0.1 (2026-10-31)
- Update to latest version from wger/server
- Upstream tag : 2.8.0-dev.4
 
## 2.8.0 (2026-10-24)
- Update to latest version from wger/server
- Upstream tag : 2.8.0-dev.2
## 2.8.0-dev.1.4 (2026-10-21)

- Fix importing long-lived SQLite databases into Postgres when groups still reference permissions for models removed by upstream (#3138).
- Correct the import error that told users to empty a "half-populated" Postgres database: a failed `loaddata` is rolled back, and the next start imports again without any manual step.
- Show the PostgreSQL connection error once while the PowerSync import check waits, retry transient connection failures, and fail immediately for errors such as a wrong password or missing role/database (#3123).
- Reuse the persistent `SECRET_KEY` before PowerSync runs wger management commands, so the session-persistence warning no longer appears after the add-on has started once (#3123).
- README: use the Postgres 17 add-on's internal hostname in the PowerSync example, so port 5432 can stay closed, and say which characters a database password can safely contain (#3123).

## 2.8.0-dev.1.3 (2026-10-20)

- Fix the PowerSync SQLite import failing with `CommandError: Unknown model: admin.logentry`, which kept wger from starting. wger does not install Django's admin app, so the import no longer asks `dumpdata` to exclude its log table (#3134).
- README: correct when `/ps/` stays unrouted and when wger still starts. A wrong `wal_level` is detected only after wger is up, so `/ps/` then answers 502 rather than being unrouted (#3134).

## 2.8.0-dev.1.2 (2026-10-19)

- Fix `root is not in the sudoers file` at startup, which made the PowerSync SQLite import fail (and wger refuse to start), and stopped the JWT keys from being generated. The image's `/etc/sudoers` only allowed the `wger` user; it now allows root too (#3123).

## 2.8.0-dev.1.1 (2026-10-16)

- BACKUP FIRST
- Fix blank dashboard and non-working menus caused by 404s on frontend assets (bootstrap, htmx, fontawesome, react components). Upstream's entrypoint only collects static files when `DJANGO_DEBUG` is explicitly `False`, which the add-on never set; it is now set in the image (#3123).
- Set `DJANGO_DEBUG=False` in the default `env_vars` option for new installs; the image keeps it as a fallback for existing installs, whose options are not updated.
- Generate `SECRET_KEY`, `JWT_PRIVATE_KEY` and `JWT_PUBLIC_KEY` on first start and store them in `/data/secrets.env`. This fixes the wger mobile app login failing with a 500 error, and keeps web sessions across restarts. Values set through `env_vars` still take precedence.
- Add optional PowerSync support, so the official wger mobile app (2.0.3 and newer) can sync offline (#2950). Set the new `POWERSYNC_ENABLED` option to start a PowerSync service inside the add-on, reached at `<SITE_URL>/ps/` through the add-on's own nginx, exactly as upstream's docker deployment serves it.
- ⚠ PowerSync cannot replicate from SQLite, so enabling it means pointing wger at a Postgres database (for example the Postgres 17 add-on) with `PS_DATABASE_URI`. **The add-on copies your SQLite data across for you on the first start.** It never writes to the SQLite file — it reads a copy — and it only ever imports into a Postgres database with no user accounts at all, which is wger's own test for a database that was never set up, so once your data is there turning PowerSync off and on again later imports nothing and leaves it alone. The two databases do not stay in step afterwards: whichever one wger is pointed at is the live one. If the import cannot finish, the add-on refuses to start wger rather than let the empty Postgres database be set up as a new instance, which would make the SQLite data look unnecessary for ever after. Read the PowerSync section of the add-on documentation before switching.
- PowerSync settings can be supplied either through the add-on's `env_vars` option or through the `CONFIG_LOCATION` config.yaml file; both are read.
- With `POWERSYNC_ENABLED` unset, the option defaults to off, no new process runs, no database is touched and the SQLite database stays the default. Two things are different even then, both harmless: a `/ps/` route left behind by an earlier enabled run is removed at startup, and nginx parses one additional `map` that nothing uses. The PowerSync files ship in the image either way, which makes it about 90 MB larger to download.

## 2.8.0-dev.1 (2026-10-10)
- Update to latest version from wger/server
 
## 2.8.0-dev.0 (2026-09-12)
- Update to latest version from wger/server
## 2.6.4 (2026-09-04)

- Fix the add-on failing to start on a fresh install with `django.core.exceptions.ImproperlyConfigured: Set the DJANGO_DB_ENGINE environment variable`. The upstream `wger/server` image stopped shipping database defaults, and `settings/main.py` reads `DJANGO_DB_ENGINE` and `DJANGO_DB_DATABASE` with no fallback, so the add-on now sets them explicitly to sqlite at `/data/database.sqlite` — the same location the previous startup rewrite produced, so existing databases keep working.
- Set `DJANGO_PERFORM_MIGRATIONS=True`, as upstream's own docker deployment does, so an existing database gets new migrations applied when the add-on is rebuilt against a newer upstream release.
- Drop the startup rewrite of the database path in the Python settings: upstream no longer hardcodes `/home/wger/db/database.sqlite` anywhere, so the rewrite silently did nothing and only logged a warning.
- ⚠ MAJOR CHANGE : switch to the new config logic from homeassistant. Your configuration file will have migrated from /config/addons_config/wger to a folder only accessible from my Filebrowser addon called /addon_configs/xxx-wger. This avoids the addon to mess with your homeassistant configuration folder, and allows to backup the options. Migration is automatic only for a config.yaml sitting at the default /config/addons_config/wger/config.yaml. If you had pointed CONFIG_LOCATION somewhere else inside the homeassistant config folder, or had a custom script at /homeassistant/addons_autoscripts/wger.sh, move the file to /addon_configs/xxx-wger/ by hand and update the option. Please be sure to update all your links ! For more information, see here : https://developers.home-assistant.io/blog/2023/11/06/public-addon-config/

## 2.6.3 (2026-08-01)

- Version renamed from `2.6-dev-3`, which Home Assistant could not order and therefore could not reliably offer as an update: every number of the previous version is kept, as a section of its own. The addon itself and the upstream version it tracks are unchanged

## 2.6-dev-3 (2026-06-16)
- Fix fresh-install startup by making the persistent `/data/static` and `/data/media` directories writable by the `wger` user without recursively changing all of `/data`.
- Preserve existing persistent data by reusing `/data/database.sqlite` when present, and migrating a legacy `/home/wger/db/database.sqlite` only if no persistent database exists yet.
- Make nginx startup idempotent and fail loudly if its configuration is invalid, instead of masking nginx startup errors that can leave the add-on web port closed.

## 2.6-dev-2 (2026-06-16)
- Fix startup script database path rewrite by switching the `settings.py` matching with `*.py` since last update moved the settings.py file into several files within the settings folder
## 2.6-dev (2026-04-23)
- Update to latest version from wger/server
## 2.5-dev-3 (2026-03-09)
- Fix startup script database path rewrite by scanning `/home` for matching `settings.py` files and patching all matches.

## 2.5-dev-2 (25-02-2026)
- Minor bugs fixed

## 2.5-dev (2026-01-21)
- Update to latest version from wger/server
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## 2.4-11 (2025-09-19)
- Minor bugs fixed
## 2.4-10 (2025-09-19)
- Minor bugs fixed
## 2.4-9 (2025-09-01)
- Minor bugs fixed
## 2.4-6 (2025-09-01)
- Minor bugs fixed
## 2.4-4 (2025-09-01)
- Minor bugs fixed
## 2.4-3 (2025-09-01)
- Minor bugs fixed
## 2.4-2 (2025-07-15)

- Minor bugs fixed

## 2.4-dev (2025-04-12)

- Update to latest version from wger/server

## 2.3-dev (2023-12-09)

- Update to latest version from wger/server

## 2.2-dev-8 (2023-11-09)

- Minor bugs fixed

## 2.2-dev-6 (2023-08-03)

- Minor bugs fixed

## 2.2-dev-5 (2023-03-11)

- Bug updates
- Implement healthcheck

## 2.2-dev (2022-12-10)

- Update to latest version from wger/devel
- Allow custom env variables through config.yaml
