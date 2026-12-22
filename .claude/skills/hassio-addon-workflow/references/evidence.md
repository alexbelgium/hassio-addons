# Evidence

## Reproducing without Docker

On the Home Assistant host there is no Docker. (Elsewhere use `scripts/run_image.sh`.)

1. **Installed there?** `curl -s -H "Authorization: Bearer $SUPERVISOR_TOKEN" http://supervisor/addons`
   lists slug, version and state. A running add-on answers on `<repo-hash>-<slug>:<port>`, e.g.
   `db21ed7f-omniroute:20128`. Check that its version is the reporter's.
2. **Otherwise unpack the shipped image**:
   `scripts/image_rootfs.sh ghcr.io/alexbelgium/<slug>-<arch>:<version> /data/claude/.work/repro-<n>/root`.
   If it stops on zstd layers and no `zstd` is installed, unpack the Dockerfile's `FROM` image, and
   say that the add-on's own startup changes were not in the test. Copy the app folder aside first:
   entrypoints often patch files at start.
3. **Run it as the add-on does**: export what its `services.d/*/run` and cont-init scripts set,
   start the app through the image's own wrapper, in the background, and poll a health URL. Replay
   the reporter's request, then a control without the suspected cause.
4. **`GLIBC_2.xx not found`**: use the image's own loader. `find <root> -name 'ld-linux-*.so.*' -type f`,
   then `<loader> --library-path <root>/usr/lib/x86_64-linux-gnu:<root>/lib/x86_64-linux-gnu <root>/bin/x`.
   Alpine: `<root>/lib/ld-musl-*.so.1 --library-path <root>/lib:<root>/usr/lib <root>/bin/x`.
5. Kill what you started and remove the folder.

No root there, so no s6 `/init`, chown or low ports: only the app process was tested. Say so.

## What `run_image.sh` does not show

The fake Supervisor answers `info` calls and nothing else (no MQTT or MySQL service discovery). It
runs amd64 only, unprivileged, without devices, AppArmor or a real Home Assistant frontend. Cloud
containers have no IPv6, so a server that listens on `[::]` fails there (baikal, librespeed). For a
browser test of ingress, or any bug that depends on the path, stop `addon_test_supervisor` once the
add-on has started and run a proxy at its address (172.30.32.2) that strips
`/api/hassio_ingress/<token>`. Drive it with Playwright. The script itself only requests `/`.

## Reading the numbers

- **Quote private memory** when you claim what removing a process frees. RSS counts shared pages
  once per process: four processes summing to 882 MB RSS held 564 MB private.
- **A large mapping is often not resident.** Xvfb's 506 MB framebuffer shows `Rss: 0` in `smaps`.
- **`free` and `/proc/meminfo` show the host**, not the add-on.
- **Sample CPU for 20 s or more.** The same process measured 2.3% over 3 s and 21.6% over 20 s.
- Is it duplicated? `ps -ef --forest`. Is the flag set? `tr '\0' '\n' < /proc/<pid>/cmdline`. Did
  the build step run? `command -v`, `/var/log/apt/history.log`.

## Two ways a correct measurement misled

**It was true on this host only.** `/dev/shm` was 7.7 GB here, so a flag looked useless; Home
Assistant ignores `shm_size`, so elsewhere it is Docker's 64 MB and removing the flag brought a
crash loop back. SABnzbd reads `X-Forwarded-For`, so ingress sent it; the app then *rejected* every
remote user (#3019, #3023), and every test had run from inside the container. Detect a condition at
runtime instead of assuming it, record ownership instead of inferring it, and test the path a
remote user takes.

**It proved a step, not the result.** A resolution cap wrote its env file correctly and Xvfb never
read it. GPU flags reached Chromium's command line and its GPU process still ran with
`--use-gl=disabled`. Both passed CI and merged. Check the last consumer: the running process, the
served page, the stored file.
