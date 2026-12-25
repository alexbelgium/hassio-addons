## 20261223 (23-12-2026)
- BattyBirdNET Belgium build 10 (fork PR #96): a new model file on Hugging Face (alexbelgium/BattyBirdNET-Belgium). An installed build 9, 8 or 6 is offered the update in Models (release 3.0, 2.0 or 1.0 to 4.0); recommended bat threshold stays 0.5. It finds more pipistrelle social calls; other bats and speed are unchanged

## 20261221 (21-12-2026)
- BattyBirdNET Belgium build 9 (fork PR #96): a new model file on Hugging Face (alexbelgium/BattyBirdNET-Belgium). An installed build 8 or build 6 is offered the update in Models (release 2.0 or 1.0 to 3.0); recommended bat threshold stays 0.5

## 20261217 (17-12-2026)
- BSG-BAT Belgium v2 (fork PR #97): a new model file on Hugging Face (alexbelgium/BSG-BAT-Belgium). An installed v1 is offered the update in Models (release 1.0 to 2.0); suggested thresholds 0.87 in general, about 0.83 on 192 kHz recorders. For serotine, BattyBirdNET Belgium build 8 remains more reliable

## 20261216.1 (16-12-2026)
- BattyBirdNET Belgium build 8 (fork PR #96): a new model file on Hugging Face (alexbelgium/BattyBirdNET-Belgium). An installed build 6 is offered the update in Models (release 1.0 to 2.0); recommended bat threshold stays 0.5

## 20261216 (16-12-2026)
- Synced with upstream BirdNET-Go main and the current open fork PRs, now including PR #97 (BSG-BAT Belgium bat model in the model catalog, files on Hugging Face alexbelgium/BSG-BAT-Belgium), stacked on PR #96 (BattyBirdNET Belgium)

## 20261213 (13-12-2026)
- Synced with upstream BirdNET-Go main (frontend dependency updates) and the current open fork PRs, including the updated PR #92 (optional pre-inference gate for bat models)

## 20261212.1 (12-12-2026)
- Synced with upstream BirdNET-Go main and the current open fork PRs; PRs #63 and #79 are adapted to upstream's openfauna metadata removal (tphakala/birdnet-go#5408), which failed the 20261212 build

## 20261207 (07-12-2026)
- Minor bugs fixed
## 20261205 (05-12-2026)
- Minor bugs fixed
## 20261203 (03-12-2026)
- Minor bugs fixed
## 20261201 (01-12-2026)
- Rebuild against the latest upstream BirdNET-Go main (10 commits: OpenVINO device check and migration shutdown fixes) and the current open fork PRs

## 20261130 (30-11-2026)
- Rebuild with the current open fork PRs (upstream main unchanged). The Telegram model name PR (#89) conflicted with main and with the Telegram photo PR (#4); it is updated and the model line now counts toward the visible-character caption limit

## 20261129 (29-11-2026)
- Rebuild against the latest upstream BirdNET-Go main and the current open fork PRs (upstream release 20261122). The 20261128 build failed because upstream removed a function the BatDetect2 PR still called (tphakala/birdnet-go#5300); the PR is adapted
- BatDetect2 follows upstream's new rule: with an explicit OpenVINO selection (backend `openvino`, or an OpenVINO device other than `auto`), a model that OpenVINO cannot run is left unloaded instead of falling back to ONNX Runtime. `auto` still falls back

## 20261126 (26-11-2026)
- Rebuild against the latest upstream BirdNET-Go main and the current open fork PRs. The BatDetect2 PR was refreshed onto upstream main again (OpenVINO compile retry, #5297) and the BatSpot PR is now stacked on it, since both register a new bat model at the same places

## 20261122.3 (25-11-2026)
- Fork PR #82 (BatDetect2) is refreshed onto upstream main: it conflicted with upstream's OpenVINO GPU fault handling (tphakala/birdnet-go#5282), which failed the previous build and reverted this release
- Fix "Proxy headers cannot be verified" in Settings > Security > Reverse proxy under Home Assistant ingress: the ingress nginx now overwrites X-Real-IP and X-Forwarded-For with the Supervisor's address and drops Forwarded, CF-Connecting-IP and True-Client-IP passed through from in front of Home Assistant, so BirdNET-Go can verify the client once 127.0.0.1 is a trusted proxy (`INGRESS_SKIP_AUTH` adds it, or use the "Trust 127.0.0.1" button). It also connects to BirdNET-Go on 127.0.0.1 instead of localhost
- `INGRESS_SKIP_AUTH` now uses BirdNET-Go's own Bypass Authentication instead of fork PR alexbelgium/birdnet-go#80: it trusts the ingress proxy (127.0.0.1) and lets the Supervisor (172.30.32.2/32) bypass the login; `false` removes that entry and, if it was present, turns the bypass off. If you had the option on, it keeps working; see the README for what else the bypass covers

## 20261122.2 (24-11-2026)
- The image build no longer fails when GitHub's anonymous API limit is reached: the Builder workflow now lists the fork's open PRs with its own token and hands that list to merge-prs.sh (no token enters the image). merge-prs.sh still queries the API itself when the list is missing

## 20261122.1 (24-11-2026)
- Fix the System page under Home Assistant Ingress: every sub-tab (Database, Terminal, Inference, Import/Export) showed Overview. The ingress nginx config rewrote every '/ui/...' string inside the JavaScript, including the '/ui/system/...' paths the page compares the current address with, so no tab ever matched. It also rewrote '/api/v...' strings. BirdNET-Go now adds the ingress prefix itself (tphakala/birdnet-go#5030), so these rewrites are removed. If a tab still shows Overview after the update, clear the browser cache for Home Assistant once: the old rewritten scripts are cached

## 20261122 (22-11-2026)
- Rebuild against the latest upstream BirdNET-Go main (30 new commits). Four fork PRs conflicted with main and were updated: #57 and #79 (dashboard summary), #62 (reanalyze button, which also needed a duplicate import removed) and #63 (first-daily consensus test imports). All open PRs merge and the combined tree compiles

## 20261121 (21-11-2026)
- Rebuild against the latest upstream BirdNET-Go main. The first-daily-bird consensus PR (#63) conflicted with main on the Filter settings page; it is now rebuilt as linear commits on top of main

## 20261118 (18-11-2026)
- Rebuild against the latest upstream BirdNET-Go main. The species-workspace PR, which broke the 17-11 rebuild (`scientificNameLikeEscaper` was removed upstream), compiles again
- Build: retry the GitHub API query for open fork PRs on HTTP 403/429/5xx, waiting for the rate-limit reset when GitHub gives one. The 18-11 build failed on an unauthenticated rate-limit 403 from the shared runner IP
- The BSG-BAT Background-limit PR no longer passed the frontend type check after upstream regrouped the Analysis settings page (its test referred to the removed Settings tab); its branch has been fixed
- Build: the ONNX Runtime library is taken from Microsoft's official PyPI wheel (sha256-checked) when its GitHub release cannot be downloaded; the microsoft/onnxruntime GitHub repository currently returns 404

## 20261110 (10-11-2026)
- Rebuild against the latest upstream BirdNET-Go main. All 16 open fork PRs still merge onto main and the combined tree compiles

## 20261109 (09-11-2026)
- Minor bugs fixed
## 20261108.1 (08-11-2026)
- Minor bugs fixed
 
## 20261108 (2026-11-08)
- Rebuild against the latest upstream BirdNET-Go main, and pick up fork PR #89 (detection model name in Telegram captions). All 15 open fork PRs still merge onto main and the combined tree compiles

## 20261107 (2026-11-07)
- Rebuild against the latest upstream BirdNET-Go main. The previous rebuilds (20261103.7, 20261107) were reverted because two fork PRs no longer merged: #71 clashed with #8 in the FFmpeg output arguments, and #82 (BatDetect2) was stale against upstream main. Both PRs are updated in the fork (#3214)

## 20261103.6 (2026-11-07)
- Re-apply the changes below: they were reverted because the birdnet-go-dev image build hit a merge conflict in the fork (BSG-BAT is now provided by upstream; fork PR #82 is BatDetect2-only)
## 20261103.5 (2026-11-07)
- With mariadb_auto_config off, a manually configured MariaDB connection in config.yaml is left untouched
- NEO_CACHE_DIR set through env_vars is kept; /config/cache/neo_compiler_cache is only the default
- 01-structure.sh, 33-mariadb.sh and 99-run.sh are now shared with birdnet-go by symlink; the app now starts through upstream's startup-wrapper.sh; the user /config/asound.conf override stays enabled
- Exclude cache/neo_compiler_cache/** from backups and log a message that the first start, or the first start after installing a new model, can seem to hang while the GPU cache is built
## 20261103.4 (2026-11-07)
- Share the scripts and nginx files that are identical with the birdnet-go add-on through symlinks (no behaviour change)
## 20261103.3 (2026-11-07)
- Persist the Intel GPU driver kernel cache in /config/cache/neo_compiler_cache, so the ~2 minute OpenVINO GPU model compilation only happens on the first start instead of every start
## 20261103.2 (2026-11-06)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
- Upstream tag : 20261031
## 20261103.1 (03-11-2026)
- Minor bugs fixed
## 20261103 (03-11-2026)

- Synced with upstream and rebuilt against the current open PRs of the fork. All 13 open PRs merge onto main cleanly and the combined tree builds, so no PR branch needed fixing this time

## 20261102.2 (02-11-2026)

- The bundled ONNX Runtime version is now read at build time from upstream's own Dockerfile in the merged source, instead of a separate pin here, so it always matches the ONNX Runtime binding upstream compiles against. It resolves to 1.31.1 today, the version already shipped
- Bundled ONNX Runtime bumped from 1.25.1 to 1.31.1, the version upstream pins. Since build 20261102.1 the upstream code (tphakala/birdnet-go#4631) uses an ONNX Runtime binding that requests C API version 29, which 1.25.1 (API 25) does not provide, so every model that initializes ONNX Runtime failed to load: BirdNET 3.0 was missing from the active models, the geomodel range filter fell back to the older metadata filter, and the ONNX bat models and privacy VAD could not load when enabled. BirdNET V2.4 (TFLite) and Perch V2 (OpenVINO) were unaffected

## 20261102.1 (02-11-2026)

- Rebuilt against the current open PRs of the fork. Upstream landed its own model-consensus false-positive filter, which conflicted with the first-daily-consensus PR (alexbelgium/birdnet-go#63) in `config.schema.json`, the realtime settings struct, the clone helper and their tests; its branch has been merged with main so both filters live side by side. Version `20261102` was taken by the reverted build earlier today, hence `.1`.

## 20261030.2 (30-10-2026)
- Minor bugs fixed
## 20261030.1 (30-10-2026)
- Minor bugs fixed
## 20261030 (30-10-2026)
- Minor bugs fixed
## 20261029.2 (30-10-2026)
- Minor bugs fixed
## 20261029.1 (29-10-2026)

- Rebuilt with the new BatDetect2 / BSG-BAT bat classifier PR of the fork. It conflicted with the first-daily-consensus PR in the generated `config.schema.json`; its config type has been renamed on the PR branch so both merge cleanly. The `forkmodels` option key is unchanged.

## 20261029 (29-10-2026)

- Synced with upstream and rebuilt against the current open PRs of the fork. The species-workspace PR no longer compiled once the reanalyze PR moved the reanalysis modal into a shared host, so `actions.reanalyzeTarget` and `actions.closeReanalyze` were gone; its branch has been fixed to open the modal through that host.

## 20261028 (28-10-2026)

- Synced with upstream and rebuilt against the current open PRs of the fork. The 20261027 build failed and was auto-reverted: the first-daily-consensus PR imported `hasSettingsChanged` twice after its merge with main. The species-workspace PR also no longer compiled on main (`publishAndSaveSettings` and `noteToDetectionResponse` were removed upstream). Both PR branches have been fixed.

## 20261020 (20-10-2026)

- Synced with upstream and rebuilt against the current open PRs of the fork. Fork PR #60 (Safari/WebKit live spectrogram) no longer merged onto main after the audio source-node cache refactor; its branch has been updated with main.

## 20261016 (16-10-2026)

- Rebuild against the current open PRs of the fork. The first two 20261016 builds failed and were auto-reverted. In the first, the first-daily-consensus PR no longer merged onto upstream main (`processApprovedDetection` gained a `settings` argument). In the second, the reanalyze PR still imported `internal/audiocore/convert`, which upstream removed; it now decodes with go-audio-dsp. Both PR branches have been updated with main.

## 20261013.1 (13-10-2026)

- Rebuild against the current open PRs of the fork, after fixing two that did not compile: the species-workspace PR called an undefined `isSpectrogramFileFor` (now the shared `specfile` grammar), and the reanalyze PR called `DetectionCache.Flush`, which does not exist (now `Invalidate`). The 20261006 and first 20261013 builds failed on those and were auto-reverted.

## 20260929.1 (30-09-2026)
- New `INGRESS_SKIP_AUTH` option (default `false`): when `true`, BirdNET-Go no longer asks for its own login when opened through the Home Assistant sidebar (ingress), since Home Assistant has already signed you in. Direct access on port 8080 still requires the login.
- Security: the ingress web server now only accepts connections from the Home Assistant Supervisor, as Home Assistant requires.
## 20260929 (29-09-2026)
- Synced with upstream; merged open PRs (conflicts in #62, #63, #79 resolved)
## 20260920.2 (19-09-2026)
- Minor bugs fixed
## 20260920 (19-09-2026)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
## 20260919 (18-09-2026)
- Minor bugs fixed
## 20260918 (18-09-2026)
- Minor bugs fixed
## 20260917.2 (17-09-2026)
- Minor bugs fixed
## 20260917.1 (17-09-2026)
- Minor bugs fixed
## 20260917 (17-09-2026)
- Minor bugs fixed
## 20260916.2 (16-09-2026)
- Minor bugs fixed
## 20260916.1 (16-09-2026)
- Minor bugs fixed
## 20260916 (16-09-2026)
- Minor bugs fixed
## 20260915 (15-09-2026)
- Minor bugs fixed
## 20260912.2 (12-09-2026)
- Minor bugs fixed
## 20260912 (12-09-2026)
- Minor bugs fixed
## 20260910.4 (11-09-2026)
- Minor bugs fixed
## 20260910.3 (11-09-2026)
- Minor bugs fixed
## 20260910.2 (11-09-2026)
- Minor bugs fixed
## 20260910 (11-09-2026)
- Migrate legacy add-on configuration map names to current app configuration terminology.
## 20260909.7 (10-09-2026)
- Correct the "first daily detection consensus" README section (review feedback on PR #3056): a merged-upstream setting stays in the build rather than disappearing, every attempt for a species is held back until one is accepted rather than only the first, and the "known to every active bird model" exemption is scoped per audio source, matching the implementation.
## 20260909.6 (10-09-2026)
- Document the fork-only "first daily detection consensus" setting (alexbelgium/birdnet-go#63): requires a second model to confirm each bird species' first detection of the day. Off by default; no behaviour change unless enabled.
## 20260909.5 (09-09-2026)
- Minor bugs fixed
## 20260909.4 (09-09-2026)
- Minor bugs fixed
## 20260909.3 (09-09-2026)
- Minor bugs fixed
## 20260909.2 (09-09-2026)
- Minor bugs fixed
## 20260909 (09-09-2026)
- Minor bugs fixed
## 20260908.2 (08-09-2026)
- Minor bugs fixed
## 20260908.1 (08-09-2026)
- Synced with upstream birdnet-go (4 commits); re-merges the open fork PRs, adding fork PR #62 (reanalyze a clip with every loaded model + one-click correction)
## 20260908 (08-09-2026)
- Synced with upstream birdnet-go (7 commits); re-merges the open fork PRs
## 20260907 (07-09-2026)
- Rebuild: re-merges the open fork PRs, picking up the updated fork PR #57
## 20260901.4 (01-09-2026)
- Minor bugs fixed
## 20260901.3 (01-09-2026)
- Rebuild: live spectrogram in Currently Hearing now uses the same SoX recipe, palette and 2:1 ratio as the detection spectrograms, with a kHz axis overlay (fork PR #61)
## 20260901.2 (01-09-2026)
- Rebuild: re-merges the open fork PRs, adding a static SoX spectrogram of the chunk being analysed to the Currently Hearing card (fork PR #61)
## 20260901.1 (01-09-2026)
- Minor bugs fixed
## 20260901 (01-09-2026)
- Synced with upstream birdnet-go (7 commits, incl. Go 1.27 upgrade); build image bumped to golang:1.27-trixie to match; resolved merge conflict in fork PR #6
## 20260829.2 (29-08-2026)
- Minor bugs fixed
## 20260829.1 (29-08-2026)
- Minor bugs fixed
## 20260829 (29-08-2026)
- Minor bugs fixed
## 20260828.2 (28-08-2026)
- Synced with upstream birdnet-go; fork PR #57 updated
## 20260828.1 (28-08-2026)
- Synced with upstream birdnet-go; resolved merge conflict in fork PR #6
## 20260828 (28-08-2026)
- Minor bugs fixed
## 20260826.1 (26-08-2026)
- Synced with upstream birdnet-go; new/updated PRs pending in fork
## 20260826 (26-08-2026)
- Minor bugs fixed
## 20260729.1 (2026-08-01)

- Version renamed from `source-20260729.1`, which Home Assistant could not order and therefore could not reliably offer as an update: every number of the previous version is kept, as a section of its own. The addon itself and the upstream version it tracks are unchanged

## source-20260729.1 (29-07-2026)
- Minor bugs fixed
## source-20260717 (17-07-2026)
- Minor bugs fixed
## source-20260716.02 (16-07-2026)
- Minor bugs fixed
## source-20260716 (16-07-2026)
- Minor bugs fixed
## source-20260714 (14-07-2026)
- Minor bugs fixed
## source-20260709 (09-07-2026)
- Minor bugs fixed
## source-20260708-4 (08-07-2026)
- Minor bugs fixed
## source-20260708-3 (08-07-2026)
- Minor bugs fixed
## source-20260708-2 (08-07-2026)
- Minor bugs fixed
## source-20260708 (08-07-2026)
- Minor bugs fixed
## source-20260706-update (06-07-2026)
- Minor bugs fixed
## source-20260706 (06-07-2026)
- Minor bugs fixed
## source-20260705-3 (05-07-2026)
- Harden the `output.sqlite.path` rewrite added for the persistence fix: reject paths containing `..` traversal segments (shared `validate_safe_path` check), and create the destination's parent directory under `/config` when the relative path includes a subdirectory (e.g. `db/birdnet.db`), since SQLite does not create missing parent directories itself.

## source-20260705-2 (05-07-2026)
- Fix detections/database not persisting across restarts on a fresh install: upstream's default `config.yaml` ships `output.sqlite.path: birdnet.db` (relative) explicitly, so the missing-only (`//=`) seeding introduced previously never rewrote it to an absolute path. A relative path resolves against the app's ephemeral working directory, so the database was silently recreated empty on every restart. Any relative `output.sqlite.path` is now rewritten to live under the persistent `/config` on startup; values already set to an absolute path are left untouched. (https://github.com/tphakala/birdnet-go/discussions/3774)

## source-20260705 (05-07-2026)
- Minor bugs fixed
## source-2026070 (05-07-2026)
- Minor bugs fixed
## source-20260703 (03-07-2026)
- Minor bugs fixed
## source-20260702-em (02-07-2026)
- Minor bugs fixed
## source-20260702-2 (02-07-2026)
- Minor bugs fixed
## source-20260701 (01-07-2026)
- Minor bugs fixed
## source-20260629-3 (29-06-2026)
- Minor bugs fixed
## source-20260629-2 (29-06-2026)
- Minor bugs fixed
## source-20260629 (29-06-2026)
- Minor bugs fixed
## source-20260627-v3 (28-06-2026)
- Minor bugs fixed
## source-20260627-v2 (27-06-2026)
- Minor bugs fixed
## source-20260627 (27-06-2026)
- Minor bugs fixed
## source-20260626-5 (26-06-2026)
- Minor bugs fixed
## source-20260626-4 (26-06-2026)
- Minor bugs fixed
## source-20260626-3 (26-06-2026)
- Minor bugs fixed
## source-20260626 (26-06-2026)
- Minor bugs fixed
## source-20260625-14 (26-06-2026)
- Minor bugs fixed
## source-20260625-13 (25-06-2026)
- Minor bugs fixed
## source-20260625-12 (25-06-2026)
- Minor bugs fixed
## source-20260625-11 (25-06-2026)
- Minor bugs fixed
## source-20260625-10 (25-06-2026)
- Minor bugs fixed
## source-20260625-5 (25-06-2026)
- Minor bugs fixed
## source-20260625-4 (25-06-2026)
- Minor bugs fixed
## source-20260625-3 (25-06-2026)
- Minor bugs fixed
## source-20260625-2 (25-06-2026)
- Minor bugs fixed
## source-20260625 (25-06-2026)
- Minor bugs fixed
## source-20260624-6 (24-06-2026)
- Minor bugs fixed
## source-20260624-5 (24-06-2026)
- Minor bugs fixed
## source-20260624-4 (24-06-2026)
- Minor bugs fixed
## source-20260624-3 (24-06-2026)
- Minor bugs fixed
## source-20260624-2 (24-06-2026)
- Minor bugs fixed
## source-20260623-3 (23-06-2026)
- Minor bugs fixed
## source-20260623-2 (23-06-2026)
- Minor bugs fixed
## source-20260623 (23-06-2026)
- Minor bugs fixed
## source-20260622 (23-06-2026)
- Minor bugs fixed
## source-20260621-5 (22-06-2026)
- Minor bugs fixed
## source-20260621-4 (22-06-2026)
- Minor bugs fixed
## source-20260621-3 (22-06-2026)
- Minor bugs fixed
## source-20260621-2 (22-06-2026)
- Minor bugs fixed
## source-20260621-1 (21-06-2026)
- Fix OpenVINO load failure: bundle oneTBB (libtbb.so.12) from OpenVINO 3rdparty libs so libopenvino_c.so resolves at runtime
## source-20260620-13 (21-06-2026)
- Minor bugs fixed
## source-20260620-12 (21-06-2026)
- Minor bugs fixed
## source-20260620-11 (21-06-2026)
- Minor bugs fixed
## source-20260620-10 (21-06-2026)
- Minor bugs fixed
## source-20260620-7 (21-06-2026)
- Minor bugs fixed
## source-20260620-6 (21-06-2026)
- Minor bugs fixed
## source-20260620-5 (21-06-2026)
- Minor bugs fixed
## source-20260620-4 (21-06-2026)
- Minor bugs fixed
## source-20260620-3 (21-06-2026)
- Minor bugs fixed
## source-20260620-2 (21-06-2026)
- Minor bugs fixed
## source-20260620 (21-06-2026)
- Minor bugs fixed
## source-20260619-8 (20-06-2026)
- Minor bugs fixed
## source-20260619-7 (20-06-2026)
- Minor bugs fixed
## source-20260619-6 (20-06-2026)
- Minor bugs fixed
## source-20260619-5 (20-06-2026)
- Minor bugs fixed
## source-20260619-4 (20-06-2026)
- Minor bugs fixed
## source-20260619-3 (20-06-2026)
- Minor bugs fixed
## source-20260619-2 (20-06-2026)
- Minor bugs fixed
## source-20260619 (20-06-2026)
- Minor bugs fixed
## source-20260618-3 (18-06-2026)
- Minor bugs fixed
## source-20260618-2 (18-06-2026)
- Minor bugs fixed
## source-20260617-4 (18-06-2026)
- Minor bugs fixed
## source-20260617-3 (17-06-2026)
- Minor bugs fixed
## source-20260617-2 (17-06-2026)
- Minor bugs fixed
## source-20260617 (17-06-2026)
- Minor bugs fixed
## source-20260616-2 (16-06-2026)
- Minor bugs fixed
## source-20260616 (16-06-2026)
- Minor bugs fixed
## source-20260615bats (15-06-2026)
- Minor bugs fixed
## source-20260615 (15-06-2026)
- Minor bugs fixed
## source-20260614-2 (14-06-2026)
- Minor bugs fixed
## source-20260614 (14-06-2026)
- Minor bugs fixed
## source-20260613 (13-06-2026)
- Minor bugs fixed
## source-20260612-4 (13-06-2026)
- Minor bugs fixed
## source-20260612-3 (12-06-2026)
- Minor bugs fixed
## source-20260612-2 (12-06-2026)
- Minor bugs fixed
## source-20260612 (12-06-2026)
- Minor bugs fixed
## source-20260610-9 (11-06-2026)
- Minor bugs fixed
## source-20260610-8 (11-06-2026)
- Minor bugs fixed
## source-20260610-7 (11-06-2026)
- Minor bugs fixed
## source-20260610-6 (11-06-2026)
- Minor bugs fixed
## source-20260610-5 (11-06-2026)
- Minor bugs fixed
## source-20260610-4 (10-06-2026)
- Minor bugs fixed
## source-20260610-3 (10-06-2026)
- Minor bugs fixed
## source-20260610-2 (10-06-2026)
- Minor bugs fixed
## source-20260610 (10-06-2026)
- Minor bugs fixed
## source-20260608-8 (09-06-2026)
- Minor bugs fixed
## source-20260608-7 (09-06-2026)
- Minor bugs fixed
## source-20260608-6 (08-06-2026)
- Minor bugs fixed
## source-20260608-5 (08-06-2026)
- Minor bugs fixed
## source-20260608-4 (08-06-2026)
- Minor bugs fixed
## source-20260608-3 (08-06-2026)
- Minor bugs fixed
## source-20260608-2 (08-06-2026)
- Minor bugs fixed
## source-20260608 (08-06-2026)
- Minor bugs fixed
## source-20260607-4 (07-06-2026)
- Minor bugs fixed
## source-20260607-3 (07-06-2026)
- Minor bugs fixed
## source-20260607-2 (07-06-2026)
- Minor bugs fixed
## source-20260607 (07-06-2026)
- **Test variant** of the birdnet-go add-on that compiles BirdNET-Go from the `alexbelgium/birdnet-go` fork instead of pulling the prebuilt `ghcr.io/tphakala/birdnet-go` image.
- At build time, `merge-prs.sh` syncs the fork's `main` with the `tphakala/birdnet-go` upstream and merges every open non-draft ("in review") pull request on the fly, so the resulting binary is upstream main + all work currently under review.
- Home Assistant integration layers (nginx ingress, modules, init scripts, options handling) are identical to the standard birdnet-go add-on.
- Published as a separate image (`ghcr.io/alexbelgium/birdnet-go-source-{arch}`) so it never overwrites the production add-on image.
- Fix (`01-structure.sh`): create the absolute `BIRDSONGS_FOLDER` target (e.g. the default `/config/clips`) before migrating clips from a legacy `/data/clips`, so upgrades with existing recordings no longer abort startup under `set -e`.

## nightly-20260601-2 (03-06-2026)
- Minor bugs fixed
## nightly-20260601 (2026-06-01)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20260524 (2026-05-30)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20260429-405 (2026-05-30)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20260525-3 (28-05-2026)
- New `mqtt_auto_config` addon option (default `false`). When `true` and the Home Assistant MQTT addon is active, `realtime.mqtt.{enabled,broker,username,password}` are written directly to `config.yaml` on every restart. When `false` but Mosquitto is detected, the addon still logs the broker details and reminds you about the option — nothing is written.
- New `mariadb_auto_config` addon option (default `false`). When `true` and the Home Assistant MariaDB addon is active, `output.mysql.*` is filled in and `output.sqlite.enabled` is set to `false`. When `false` but MariaDB is detected, the addon logs the credentials and reminds you about the option.
- **Breaking**: `output.sqlite.path` and `logging.file_output.*` are now seeded only when missing from `config.yaml` (previously overwritten every restart). Values changed through the BirdNET-Go UI or by hand-editing `config.yaml` now survive container restarts. If you relied on `LOG_MAX_SIZE_MB` / `LOG_MAX_AGE_DAYS` addon options to override an existing setting in `config.yaml`, remove the existing key from `config.yaml` or edit it directly — the option will only be applied on first run.
- **Breaking (UI only)**: The nginx ingress reverse-proxy no longer rewrites HTML `href`/`src`/`action` attributes; upstream BirdNET-Go handles those itself via `X-Ingress-Path`. JavaScript string-literal rewrites are unchanged. Please file an issue if you see broken images, links, or forms in the ingress UI after upgrade.
- Fix database-migration restore: the timestamped backup created during a `BIRDSONGS_FOLDER` change was being written to the script's working directory and looked up under a fresh timestamp on restore, so a SQL failure left the user unable to recover. Backup path is now absolute and reused for restore.
- Harden the `BIRDSONGS_FOLDER` SQL/YAML path substitution: paths containing characters outside `[A-Za-z0-9._/-]` are now rejected up front instead of being interpolated raw into the SQL UPDATE statement.
- Tolerate a missing internet connection on first boot: if the default `config.yaml` cannot be downloaded from GitHub, the init script now seeds an empty YAML document so the addon-defaults block populates a usable config (rather than aborting the script on the next `yq` call under `set -e`).
- Warn (without failing the build) if the upstream `entrypoint.sh` patch target drifts in a new nightly.
- Remove a dead nginx upstream definition that pointed at an unused port.

## nightly-20260525-2 (26-05-2026)
- Suppress noisy startup logs: silence `chmod /dev/snd` errors on the read-only HA mount, and hide unavailable ALSA plugins (JACK, OSS, dsnoop) from device enumeration so libjack and pcm_oss/dsnoop probes no longer print at launch. ALSA overrides are written to `/root/.asoundrc` (since `/etc/asound.conf` is read-only in this environment).
- Allow advanced users to override the ALSA config by dropping a custom `asound.conf` into the addon config folder.
- Add LOG_MAX_SIZE_MB and LOG_MAX_AGE_DAYS addon options to manage log storage size
- Automatically trim log files exceeding configured age on startup

## nightly-20260525 (26-05-2026)
- Minor bugs fixed

## nightly-20260511-414-2 (22-05-2026)
- Minor bugs fixed

## nightly-20260511-414 (2026-05-16)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260429-405 (2026-05-02)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260321-397 (2026-03-26)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260315 (2026-03-21)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260311 (2026-03-14)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20260118-2 (17-02-2026)
- Minor bugs fixed

## nightly-20260118 (2026-01-21)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260113 (2026-01-14)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260111 (2026-01-12)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20260110 (2026-01-10)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20251223-2 (2025-12-27)
- Minor bugs fixed
## nightly-20251224 (2025-12-24)
- Minor bugs fixed

## nightly-20251223 (2025-12-23)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20251214 (2025-12-20)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

- Preserve the microphone selected in the BirdNET-Go UI unless the `homeassistant_microphone` option explicitly forces the default device.

## "nightly-20251028" (2025-11-01)
- Minor bugs fixed

## nightly-20251028 (2025-11-01)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## "nightly-20251012" (2025-10-18)
- Minor bugs fixed

## nightly-20251012 (2025-10-18)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20251008 (2025-10-11)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20250904_6 (2025-09-17)
- New option "homeassistant_microphone". If set to true, will use homeassistant's microphone by setting the audio_card to "default". Please use the addon options to select the device to which "default" is allocated

## nightly-20250904 (2025-09-06)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20250826 (2025-08-30)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20250813 (2025-08-16)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20250805 (2025-08-09)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20250731-4 (2025-08-04)
- Minor bugs fixed
## nightly-20250731-3 (2025-08-04)
- Minor bugs fixed
## nightly-20250731-2 (2025-08-02)
- Minor bugs fixed

## nightly-20250731 (2025-08-01)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)
## nightly-20250730 (2025-07-30)
- Minor bugs fixed
## nightly-20250725-2 (2025-07-28)
- Fix /asset path
- Added 9090 telemetry port

## nightly-20250725 (2025-07-25)
- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## nightly-20250710 (2025-07-12)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 20250710 (2025-07-12)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 20250704 (2025-07-07)

- Minor bugs fixed

## 20250508 (2025-07-05)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 20250419 (2025-05-17)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 20250427-7 (2025-05-15)

- Breaking change: COMMAND addon option removed. Please instead use the config.yaml to define the RTSP feeds
- Use entrypoint

## 20250427-2 (2025-04-27)

- Minor bugs fixed

## 20250427 (2025-04-27)

- Minor bugs fixed

## 20250316 (2025-04-26)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 0.6.4-3 (2025-04-07)

- Minor bugs fixed

## 0.6.4-2 (2025-03-30)

- Minor bugs fixed

## 0.6.4 (2025-03-17)

- Minor bugs fixed

## 0.6.3 (2025-03-15)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 0.6.2-2 (2025-02-21)

- Minor bugs fixed

## 0.6.2 (2025-02-21)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 20250126-2 (2025-02-21)

- Minor bugs fixed

## 20250126 (2025-02-15)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 0.6.0-nightly-20250124 (2025-01-25)

- Minor bugs fixed

## 0.6.0-4 (2025-01-21)

- Fix sounds play
- Correct sqlite for //

## 0.6.0 (2025-01-18)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 20250103-10 (2025-01-17)

- BREAKING CHANGE : improve implementation of addon options such as Birdsongs folder. Please check the log at first start if anything is different than you expected
- WARNING : your files will move to the new Birdsongs folder in case of change
- WARNING : your db will be modified in case of Birdsongs folder change to still allow access to files. A backup will always be created
- Fix ingress issues

## 20250103 (2025-01-11)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 25-4 (2024-12-29)

- Fixed https://github.com/alexbelgium/hassio-addons/issues/1687

## 25-3 (2024-12-28)

- avx2 support added by @tphakala

## 25-2 (2024-12-21)

- Minor bugs fixed

## 25 (2024-12-21)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 0.5.5-11 (2024-10-22)

- Minor bugs fixed

## 0.5.5-10 (2024-09-30)

- Minor bugs fixed

## 0.5.5-9 (2024-07-06)

- Correct indentation issue

## 0.5.5-8 (2024-07-03)

- New option : set the audio clip directory from addon options

## 0.5.5-2 (2024-06-25)

- Minor bugs fixed

## 0.5.5 (2024-06-22)

- Update to latest version from tphakala/birdnet-go (changelog : https://github.com/tphakala/birdnet-go/releases)

## 0.5.5 (2024-06-20)

- Minor bugs fixed

## 0.5.3-3 (2024-06-07)

- Minor bugs fixed

## 0.5.3-2 (2024-06-07)

- Minor bugs fixed

## 0.5.3 (2024-05-26)

- Minor bugs fixed

## 0.5.2 (2024-05-04)

- Minor bugs fixed

## 0.5.1-4 (2024-04-23)

- Feat : provide mariadb information in the startup log to allow its usage

## 0.5.1-3 (2024-04-23)

- Feat : Allow mounting of SMB and local drives to store the audio clips on an external drive

## 0.5.1 (2024-04-22)

- Initial build
