# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a Home Assistant add-on repository containing 120+ Docker-based add-ons for the Home Assistant Supervisor. Each add-on is a self-contained directory with a Dockerfile, config schema, and S6-overlay init scripts. The repository uses GitHub Actions for CI/CD, linting, and automated upstream version tracking.

## Add-On Directory Structure

Most add-ons follow this common layout, though exceptions exist (e.g. some archived add-ons use `config.json` instead of `config.yaml`, some add-ons have `build.yaml` instead of `build.json` or no build file at all, and not every add-on includes a `rootfs/` tree):

```
addon_name/
├── config.yaml          # HA add-on metadata, schema, ports, maps
├── build.json           # Base Docker images per architecture (may be build.yaml, or absent)
├── Dockerfile           # Multi-stage build (always uses shared .templates/ scripts)
├── updater.json         # Upstream release tracking; required to enable automatic updates
├── CHANGELOG.md         # Required; must be updated on every PR
└── rootfs/              # Optional; absent in some add-ons
    └── etc/
        ├── cont-init.d/ # S6-overlay init scripts (numbered, run in order)
        └── services.d/  # S6-overlay supervised services (some add-ons use
                         # s6-overlay v3 layout at etc/s6-overlay/s6-rc.d/ instead)
```

## Dockerfile Convention

Most Dockerfiles follow this 6-section pattern (some add-ons deviate slightly, e.g. using a pinned upstream image directly instead of `ARG BUILD_FROM`):

1. **Build Image** – `ARG BUILD_FROM` + `FROM ${BUILD_FROM}`
2. **Modify Image** – S6 env vars, LSIO modifications via `ha_lsio.sh`
3. **Install Apps** – Copy `rootfs/`, download modules, install packages
4. **Entrypoint** – Set `S6_STAGE2_HOOK=/ha_entrypoint.sh`
5. **Labels** – Standard OCI + HA labels from build args
6. **Healthcheck** – curl-based check suppressed from nginx/apache logs

Shared build-time scripts are pulled from `.templates/` at build time:
- `ha_automodules.sh` – Downloads module scripts listed in `ARG MODULES=`
- `ha_autoapps.sh` – Installs packages listed in `ENV PACKAGES=`
- `ha_entrypoint.sh` – S6 stage-2 hook; launches the cont-init stack at container start
- `ha_lsio.sh` – Patches LinuxServer.io base images for HA compatibility
- `bashio-standalone.sh` – Bashio library for scripts outside Supervisor context

The `ARG MODULES=` line lists template scripts to download at build time (e.g., `00-banner.sh 01-custom_script.sh 00-smb_mounts.sh`). Commonly-used modules in `.templates/` (not exhaustive):
- `00-banner.sh` – Print the add-on startup banner
- `00-global_var.sh` – Initialize global env vars from HA options
- `00-local_mounts.sh` – Mount local disks (localdisks option)
- `00-smb_mounts.sh` – SMB/CIFS network mount support
- `00-deprecated.sh` – Print a deprecation warning for add-ons superseded by official ones
- `01-config_yaml.sh` – Map HA options → app's `config.yaml`
- `01-custom_script.sh` – Run user-provided custom scripts
- `19-json_repair.sh` – Validate/repair JSON config files
- `90-disable_ingress.sh` – Allow disabling HA ingress
- `90-dns_set.sh` – Configure custom DNS
- `91-silent.sh` – Reduce log verbosity
- `91-universal_graphic_drivers.sh` – GPU driver detection
- `99-custom_script.sh` – Run a user `script.sh` from the add-on config dir at startup

Other helper scripts in `.templates/` used at build/run time: `ha_automatic_packages.sh` (resolve package names across distros), `ha_entrypoint_modif.sh`, `00-aaa_dockerfile_backup.sh`, plus `config.template`/`script.template`/`show_text_color` (templates/assets copied into add-ons).

## config.yaml Schema

Key fields in every add-on's `config.yaml`:

```yaml
arch: [aarch64, amd64]
image: ghcr.io/alexbelgium/{slug}-{arch}
version: "X.Y.Z"          # upstream version (format varies; see Versioning section)
ingress: true/false
ingress_port: 8000
map:
  - app_config:rw        # /app_configs/<hostname>/
  - share:rw
  - media:rw
  - ssl
schema:
  env_vars:                # Allows arbitrary env var passthrough
    - name: match(^[A-Za-z0-9_]+$)
      value: str?
  PUID: int
  PGID: int
  TZ: str?
  networkdisks: str?       # SMB mounts
  localdisks: str?         # Local disk mounts
```

The `env_vars` schema key enables the env-var passthrough mechanism. At runtime the `00-global_var.sh` cont-init module reads `/data/options.json` and exports each key as an environment variable (writing to `/.env` and `/etc/environment`). `ha_entrypoint.sh` is the S6 stage-2 hook that launches the cont-init stack but does not itself perform the JSON-to-env conversion.

## Versioning

Add-on versions in `config.yaml` closely follow the upstream release tag and do not conform to a single fixed format. Common patterns include:

- `X.Y.Z` – plain upstream semver (e.g. `0.137.0`)
- `X.Y.Z.N` – upstream version with a local patch counter (e.g. `0.6.26.2`)
- LSIO-style tags (e.g. `1.43.1.10611-1e34174b1-ls301`)
- Date-based versions (e.g. `2026.02.28`)
- Nightly builds (e.g. `nightly-20260321-397`)

For the local patch counter, use a dot (`X.Y.Z.N`), not a hyphen. `X.Y.Z-N` parses as a semver pre-release tag, which Home Assistant Supervisor treats as *older* than plain `X.Y.Z` — it will not offer the update. New and updated add-ons should use `.N`; existing `-N` versions should be migrated to `.N` opportunistically (e.g. when that add-on is next touched), not as a standalone repo-wide sweep.

When an upstream version is bumped, update `version` in `config.yaml`. If the add-on's `Dockerfile` contains an `ARG BUILD_UPSTREAM` line, update that value too — it is the canonical place that records the upstream version at build time (it is **not** stored in `build.json`/`build.yaml`). Some add-ons do not use `BUILD_UPSTREAM` at all. The `updater.json` file tracks which upstream source/repo to monitor and records the last seen version.

## updater.json Format

```json
{
  "source": "github",           // github|dockerhub|pip|gitlab|bitbucket|helm_chart|...
  "upstream_repo": "owner/repo",
  "upstream_version": "1.2.3",  // auto-populated by addons_updater
  "slug": "addon_slug",
  "last_update": "2025-01-01",
  "github_beta": false,
  "github_fulltag": false,      // true = keep "v3.0.1-ls67", false = strip to "3.0.1"
  "github_tagfilter": "",       // require this text in release tag
  "github_exclude": "",         // exclude releases containing this text
  "paused": false
}
```

## CI/CD Workflows

**On push to master** (`onpush_builder.yaml`): Detects changed add-ons by watching `config.*` files, then sanitizes text files (Unicode spaces → ASCII, CRLF → LF) and restores shell script permissions. Auto-commits fixes with `[nobuild]` to skip rebuild loop.

**On PR** (`onpr_check-pr.yaml`): Validates CHANGELOG.md was updated, runs HA addon-linter, and tests Docker build for all changed add-ons.

**Linting** (`lint.yml`): Runs Super-Linter on the changed files of every push and PR (informational, nothing is committed). Its `lint-autofix` job is manual (`workflow_dispatch`): it lints the whole repo, fixes shell formatting with shfmt (4-space indent) and opens a PR.

**Upstream updates**: the `addons_updater` add-on, run outside GitHub Actions, bumps add-on versions to match upstream and pushes `Updater bot :` commits.

**Daily upstream updates** (`daily_addon_updater.yaml` + `.github/scripts/daily_addon_updater.sh`): for a short list of add-ons (input `addons`, else repo variable `DAILY_UPDATE_ADDONS`, else `DEFAULT_ADDONS` in the workflow), repeats the addons_updater change daily, test-builds it, then pushes to master with the `DAILY_UPDATER_TOKEN` secret (or opens a PR without it). A failed test build opens an issue and pushes nothing.

Other automation workflows:
- `daily_README.yaml` – Regenerates the root `README.md` add-on table.
- `weekly_reduceimagesize.yml` – Compresses images and opens a PR with savings.
- `weekly_stats.yaml` / `helper_stats_graphs.yaml` – Refresh the `Stats`/`Stats2` files and stat graphs.
- `daily_stale.yml` – Warns and closes stale issues/PRs.
- `on_issues_ping_submitter.yml` – Pings the mapped submitter when an issue mentions their add-on.
- `generate_stargazer_map.yml` – Regenerates the stargazer map image.

Adding `[nobuild]` anywhere in a commit message skips the builder workflow.

### AI issue triage

Issues, PRs and discussions are handled by a scheduled Claude routine (a
Claude Code desktop scheduled task on the maintainer's HA host, not a GitHub
workflow) that runs twice a day, about 05:35 and 13:35 Europe/Brussels. Its full
prompt is `.github/prompts/maintainer-routine.md`, read from `origin/master` at
the start of every run. It only opens items with new activity since its last
action, posts under the maintainer's account with an `<!-- ai-routine -->` marker
and a visible "Written by Claude (AI)" footer, and never closes, merges or
approves anything, except that it relands transient build failures (below). Manual actions keep precedence. Prompts live in
`.github/prompts/`, shared shell in `.github/scripts/`.

The routine is the only scheduled AI automation. CodeRabbit also reviews PRs, but `ai:paused` does not affect it. Each run the routine:

- classifies issues (`issue-classify.md`) and answers questions, asks for
  missing information, or points to upstream;
- diagnoses add-on bugs and small feature requests (`issue-fix.md`, the
  `hassio-addon-workflow` skill) and, when the root cause is confident, opens a
  ready `ai-fix/<addon>-<issue>` PR (`ai:fixed`); there is no plan/approval step;
- keeps its own `ai-fix/*` PRs mergeable: review threads, failed CI, conflicts;
- posts one review per head commit on external PRs (never approves);
- answers discussions it can cite a source for.

<!-- coderabbit-ai-generated:v1 -->

<!-- coderabbit-ai-generated-section:v1:cadafdcbff2eb5279c47e61e647cfbcaf592bf334169d32ca0aea77a27305288 -->

The maintainer only merges or closes its PRs. One exception: a transient infra failure (curl 5xx, 429) on a push proven to come from the updater may be relanded directly on master, one add-on per push and at most once per commit (`maintainer-routine.md` section 4.0). The `Updater bot :` subject alone is not proof. The routine waits for the Actions rollback to finish, refreshes master, and checks the revert before deciding; a missing revert may require `ai:needs-human`. Resolution requires a verified build and the intended updater changes, including Dockerfile changes, present or superseded. Failed relands go to `[build] Builds still failing after reland`, with rollback tracked until confirmed or handed to a human; a new failed attempt of an already resolved SHA is tracked separately for rollback review and is never automatically relanded again. The bot `Image build failed` issue closes only when all failures are resolved, no human handoff remains, and all pending rollbacks are cleared; it stays open otherwise. Transient failures on any other push go to `ai:needs-human`. The AI workflows

<!-- /coderabbit-ai-generated:v1 -->
`on_issues_ai_triage.yaml`, `daily_ai_fix.yaml`, `on_issue_approved.yaml`,
`on_pr_coderabbit.yml` and `on_claude_mention.yml` are kept only for reference in
`.github/workflows-disabled/`, where GitHub does not load them.

Control labels (`ai:*`) are automation-owned. Key ones: `ai:classified` (seen
once), `ai:reviewed` (routine checked it and stayed silent), `ai:fixed`
(PR opened), `ai:upstream`,
`ai:needs-info` (waiting on the reporter), `ai:needs-human` (the maintainer's
queue). `ai:plan-pending`, `ai:approved` and `ai:blocked` are legacy. `no-ai` opts an item out of the
automation but not the manual tools. **Kill switches:** create a repo label
named `ai:paused` to pause the routine.
AI fixes must never touch `.github/` or `.templates/` (the routine
checks its diff before every push). They may edit `config.yaml` freely except the upstream
part of `version`, and must never edit `updater.json` — `addons_updater` owns
both. (There is no `upstream:` key in `config.yaml`; upstream tracking lives in
`updater.json`.) They must still bump the local patch counter so Supervisor
offers the rebuild —
without it the fix ships inert. The counter boundary comes from
`updater.json`'s `upstream_version`, never from the shape of `version`: append
`.1` when the two are equal (the common case — upstream versions here run to
four or five components), increment the trailing digits only when `version` is
`upstream_version` + `.N`, and otherwise leave `version` alone. This rule is
prompt-only, not machine-enforced.

## Linting Rules

| Tool | Config | Key ignores |
|------|--------|------------|
| Hadolint | `.hadolint.yaml` | DL3002, DL3006-9, DL3018 (no pinning required) |
| ShellCheck | `.shellcheckrc` | SC2002 |
| Markdownlint | `.markdownlint.yaml` | MD013 (line length), MD025, MD033, MD041 |
| shfmt | (CI enforced) | 4-space indent |

## PR Requirements

1. Update `CHANGELOG.md` in every changed add-on (CI validates this).
2. Bump `version` in `config.yaml`.
3. All linting must pass (Hadolint, ShellCheck, Markdownlint, HA addon-linter).
4. Docker build must succeed for all declared architectures.

## S6-Overlay Init Script Naming

Scripts in `rootfs/etc/cont-init.d/` run in lexicographic order. Common numbering conventions (many add-ons use other prefixes too):
- `20-*` – Directory/folder setup
- `32-*` – Nginx ingress configuration (e.g. `32-nginx_ingress.sh`)
- `80-*` – Application configuration
- `90-*` – Misc pre-startup tasks (ssl, vpn, custom run)
- `99-*` – Final startup / launch

## User Customization

Add-ons support end-user customization without rebuilding the image (see the repo wiki). At startup, `99-custom_script.sh` looks in the add-on's config directory for a user-provided `script.sh` (seeded from `.templates/script.template`) and executes it. Combined with the `env_vars` passthrough and the custom-script modules, this lets users inject commands and environment without forking the add-on.
