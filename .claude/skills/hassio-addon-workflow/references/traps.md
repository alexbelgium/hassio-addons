# Repo-specific traps

Things that look right and are not. Each one shipped broken or cost real time. Read the sections
you are about to touch.

## Passing options to services

Four stages, and `scripts/env_trace.sh <VAR> <process>` shows which one loses the value:
`/data/options.json`; the `export <option>='<value>'` block that `00-global_var.sh` injects; s6's
`container_environment`, read only through `with-contenv`; the running process.

- **Name the option exactly as the env var the service reads** (`DRINODE`, `TZ`). The injected name
  is the option name, unchanged: `max_resolution` never becomes `MAX_RES`.
- `00-global_var.sh` runs first, so a later cont-init script cannot change what it injected.
- **Two startup modes.** With `ENTRYPOINT ["/init"]`, s6 runs `ha_entrypoint.sh` as a hook and
  services keep their own shebang. With `/usr/bin/env` + `/ha_entrypoint.sh` (dozens of add-ons) and
  `init: false`, that script is PID 1: it rewrites the first line of every service `run` file and
  starts them itself. Without `init: false` it is not PID 1, so it runs cont-init only and no
  service. Cont-init shebangs are rewritten in every mode. Check the Dockerfile and config.yaml.
- **An image whose entrypoint starts the app directly never runs `cont-init.d`** (elasticsearch,
  xteve): a script added there does nothing.
- **The script's file name decides what it receives.** `00-global_var.sh` injects options into
  `/etc/cont-init.d/*.sh` (not extensionless files). `01-config_yaml.sh` injects the values of the
  user's config.yaml only into `/etc/cont-init.d/*run*`, service `run` files and entrypoints, plus
  the s6 envdir when it exists. In an image without s6, `89-powersync.sh` missed those values and
  `89-powersync-run.sh` got them (#3125).
- `01-config_yaml.sh` writes `/.env` unquoted, so sourcing it truncates `p@ss$w0rd`. Point users to
  the `env_vars` option for passwords; it keeps special characters.
- **Empty options are exported as empty strings**, and base images often test only whether a
  variable is set. An empty `MAX_RES` gives `Xvfb -screen 0 "x24"` and no display. Constrain the
  value in the schema.
- Nothing that needs a display can run in `cont-init.d`: Xvfb is not up yet. Use the autostart.

## The app's own config

- **Never overwrite a field that users can edit in the app.** Containers are recreated at each
  restart, so an unconditional write erases their change every time (#3004, fixed in #3010). Merge,
  and only once.
- **Prefer a constant to a value that changes per boot.** The add-on's own IP changes at each
  restart. The Supervisor range `172.30.32.0/23` does not (and `::ffff:172.30.32.0/119` for
  dual-stack listeners). Trusting the whole range for **login** lets any add-on impersonate a user:
  that is the maintainer's decision.

## Stored data and migrations

Established while moving 27 add-ons to `app_config` (#3359 to #3376):

- **Copy, verify, then switch. Never move or delete the old folder.** Copy to a temporary name and
  rename, so that a full disk or a stop halfway is retried cleanly. Check free space first.
- **If the copy fails, do not start the app on empty data**: `bashio::app.stop || true`, then sleep
  in a loop. Under `set -e` a failing stop call ends the script, and the app starts anyway (#3378).
- **Test with the image's own tools.** BusyBox `cp -a -n src/. dst/` copies nothing, and its `grep`
  has no `--include`.
- A changed option **default** reaches users who never saved that option: their app opens empty.
- Saved files can contain absolute old paths (piwigo's nginx files did).
- Keep `homeassistant_config:ro` mapped: users' `!secret` values are in `/homeassistant/secrets.yaml`.
- Add-ons with an embedded database need `backup: cold`, and `backup_exclude` must not cover it.
- Test: old data, upgrade, second boot, interrupted copy. Say what a downgrade can no longer read.

## Ingress

- **Only the Supervisor may reach the ingress port**: `allow 172.30.32.2; deny all;` in the ingress
  server. Without it any other add-on gets in. `run_image.sh` checks this.
- **An app that logs users in from a proxy header** (`X-Remote-User-Name`) needs every other way in
  closed too: the direct port must strip the header, and the app's own port, usually on `0.0.0.0`,
  must refuse it. A per-boot proxy secret sent only by `ingress.conf` covers both (#3151).
- **Keep the direct port working.** The app's base-URL setting usually moves the direct port and is
  saved in the user's config. Rewrite in nginx (`sub_filter`) instead, and send
  `Accept-Encoding ""` so that it sees plain text.
- The real path starts with `/api/`: test with `/api/hassio_ingress/<token>`, not `/app` (#3205).
- Ingress rebuilds the query string: `?name` arrives as `?name=`. Send `?key=value` (#3485).
- A `proxy_set_header` in a `location` drops all those set on the `server`. Keep them at one level.
- When the image drops to a non-root user, nginx cannot open `/proc/1/fd/1`: use `error_log stderr`.
- `sub_filter` on `</body>` adds a script to every HTML page the app serves, also those it loads in
  hidden frames. Test focus and keyboard changes in Firefox too, not only Chrome (#3450).
- The linter rejects `webui` together with ingress.
- Find out what an app **does** with a proxy header before sending it (`evidence.md`, SABnzbd).

## Shell and bashio

- `while read ... < <(bashio::config ...)` gives an empty list under errexit. Capture it with
  `$(...)`, then use a here-string.
- `80-configuration.sh` and others are symlinks shared with the webtop add-ons. Add a new numbered
  script instead of editing them. `git ls-files -s <addon> | grep ^120000` lists links.
- `grep -E '^…$'` matches per line, so a multi-line value passes on its first line. Use `[[ =~ ]]`.
- A daemon started from the desktop autostart must close file descriptors above 2, or the window
  manager waits for it forever (#3369).
- `kill -0 "$pid"` fails on a live process of another user when `apparmor.txt` lacks
  `capability kill`. Test `/proc/$pid`, or the service itself (#3406, fixed in #3408).

## Dockerfile and architecture

- **The scripts named in `MODULES` are downloaded from master during the build.** A PR cannot add or
  change one and use it: merge the template first. (The `ha_*.sh` build scripts are copied from the
  branch.)
- Use `BUILD_ARCH`, not `TARGETARCH`, and declare each `ARG` in the stage that uses it: an
  undeclared one is empty, and its `if` block silently never runs. Check for what it should install.
  PR builds pass only `BUILD_FROM`, so `BUILD_ARCH` and `BUILD_VERSION` are empty there.
- **No build file**: PR builds pass an empty `BUILD_FROM` that overrides the `ARG` default. Write
  the image in `FROM`.
- The linter rejects a `build.json` image name containing a dot (`changedetection.io`). Drop the
  file and write the image in `FROM`.
- A stage added above `ARG BUILD_FROM` empties it for the last `FROM`. Move the `ARG` to the top
  (#3024).
- **A base image can lose its package manager** between releases (`apk: not found`, exit 127).
  Compare `.history[].created_by` of the two tags. A floating `:latest` base means that reverting
  does not repair the build (#3024).
- Do not test for a distro's file names (`intel_icd.x86_64.json` does not exist on Debian).

## Versioning

- `CLAUDE.md` has the format. Look at master before choosing a number: the updater may have moved it.
- **A version can only go up.** Once an add-on uses dates (`2026.12.22`), Supervisor never offers
  `1.6.1` again.
- `updater.json` belongs to the updater, and an add-on is not `paused` without asking.
- CHANGELOG heading: `## <version> (YYYY-MM-DD)`. The builder inserts a `DD-MM-YYYY` one only when
  it is missing.
- The updater replaces the upstream tag only where it stands in double quotes, such as
  `ARG BUILD_UPSTREAM="3.5.4"`. A base pinned any other way keeps the old app under a new version
  number: ask the running app for its version (obsidian_syncserver, after #3413).

## Chromium and Electron under Xvfb

- Xvfb has only software GLX, so Chromium renders on the CPU. ANGLE flags reach the command line and
  are then overridden; `gles-egl` is rejected by Mesa. A standalone ANGLE test proves the driver,
  not Chromium.
- `--disable-dev-shm-usage` guards against a 64 MB `/dev/shm`. Detect the size at runtime, and keep
  the flag when it is unknown.
- Electron apps can reject Chromium flags: Joplin exits with `Unknown flag` (#3112). Read the app's
  argument parser first.

## CI and the builder

- **"Merged" is not "on master".** The builder tries to revert a push when its build fails twice, also
  for causes outside the diff (#2993, #3346). The revert fails when a later push changed the same
  lines, and master then keeps the broken version. `post_merge_check.sh` checks the result by content, since a squashed or reverted
  commit makes ancestry meaningless.
- A failure before the build jobs can revert the push without opening an `Image build failed` issue.
- `[nobuild]` counts only in the pushed head commit's message.
- `lint-changes` reports and never blocks. Reformatting the repo is a manual job that opens a PR.
- `gh pr checks` shows a rate-limited or skipped CodeRabbit run as passed or skipped, so use
  `pr_review.sh status`.
