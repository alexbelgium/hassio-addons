 
## 1.43.6.11212.340 (2027-01-02)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.6.11212-fa660d0cd-ls340
 
## 1.43.6.11212.339 (2026-12-26)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.6.11212-fa660d0cd-ls339
 
## 1.43.6.11212.338.1 (2026-12-22)

- Fix: Plex starts when the `claim` option still has its default text. It used to stop there and never start; now the server starts unclaimed

## 1.43.6.11212.338 (2026-12-19)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.6.11212-fa660d0cd-ls338
 
## 1.43.6.11212.337 (2026-12-10)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.6.11212-fa660d0cd-ls337
 
## 1.43.6.11212.336 (2026-12-05)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.6.11212-fa660d0cd-ls336
 
## 1.43.5.11079.334 (2026-11-28)
- Healthcheck runs every 30 seconds instead of 5, to reduce idle CPU use (#3304)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.5.11079-b3b13e506-ls334
- Fix: the healthcheck could never report a failure, because `&>` is not a redirection in the `dash` shell that runs it
 
## 1.43.5.11079.333 (2026-11-17)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.5.11079-b3b13e506-ls333
 
## 1.43.5.11079.332 (2026-11-10)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.5.11079-b3b13e506-ls332
 
## 1.43.5.11079.331 (2026-11-06)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.5.11079-b3b13e506-ls331
 
## 1.43.5.11079.330 (2026-10-27)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.5.11079-b3b13e506-ls330
 
## 1.43.5.11029.329 (2026-10-24)
- Fix build: create the base image's `TMPDIR` (`/run/plex-temp`) before installing packages; the Ubuntu ca-certificates update failed in its postinst without it, breaking every later apt install
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.5.11029-6bf8af3f0-ls329
 
## 1.43.4.10903.327 (2026-10-10)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.4.10903-e5521bd8c-ls327
 
## 1.43.4.10903.326 (2026-10-03)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.4.10903-e5521bd8c-ls326
 
## 1.43.4.10903.325 (2026-09-24)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.4.10903-e5521bd8c-ls325
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
 
## 1.43.4.10903.324 (2026-09-12)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.4.10903-e5521bd8c-ls324
 
## 1.43.3.10896.322 (2026-09-05)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.3.10896-cb3ebc72d-ls322
 
## 1.43.3.10896.321 (2026-08-22)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.3.10896-cb3ebc72d-ls321
 
## 1.43.3.10861.319 (2026-08-13)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.3.10861-07dfddaeb-ls319
 
## 1.43.3.10861.318 (2026-08-08)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Upstream tag : 1.43.3.10861-07dfddaeb-ls318
## 1.43.3.10828.316 (2026-08-01)

- Version renamed from `1.43.3.10828-00f62d37d-ls316`, which Home Assistant could not order and therefore could not reliably offer as an update: every number of the previous version is kept, as a section of its own. The addon itself and the upstream version it tracks are unchanged

 
## 1.43.3.10828-00f62d37d-ls316 (2026-08-01)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
 
## 1.43.3.10828-00f62d37d-ls315 (2026-07-18)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
 
## 1.43.2.10687-563d026ea-ls311 (2026-07-04)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
 
## 1.43.2.10687-563d026ea-ls310 (2026-06-23)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
 
## 1.43.2.10687-563d026ea-ls308 (2026-06-11)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.2.10687-563d026ea-ls307 (2026-05-22)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.1.10611-1e34174b1-ls305 (2026-05-16)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.1.10611-1e34174b1-ls304 (2026-05-09)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.1.10611-1e34174b1-ls303 (2026-05-02)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.1.10611-1e34174b1-ls302 (2026-04-23)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.1.10611-1e34174b1-ls301 (2026-04-11)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10492-121068a07-ls298 (2026-04-04)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10492-121068a07-ls297 (2026-03-28)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10492-121068a07-ls296 (2026-03-21)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10492-121068a07-ls295 (2026-03-02)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10492-121068a07-ls294 (2026-02-23)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10492-121068a07-ls293 (2026-02-14)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.43.0.10467-2b1ba6e69-ls290 (2026-01-30)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
## 1.42.2.10156-f737b826c-ls289-2 (28-01-2026)
- PLEASE BACKUP
- Add configurable data_location for Plex storage (default /share/plex) with migration support when the target folder is empty.

## 1.42.2.10156-f737b826c-ls289 (2026-01-21)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.2.10156-f737b826c-ls288 (2025-12-23)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.2.10156-f737b826c-ls287 (2025-12-20)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.2.10156-f737b826c-ls286 (2025-11-29)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- The Home Assistant project has deprecated support for the armv7, armhf and i386 architectures. Support wil be fully dropped in the upcoming Home Assistant 2025.12 release


## 1.42.2.10156-f737b826c-ls285 (2025-11-15)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
- Added support for configuring extra environment variables via the `env_vars` add-on option alongside config.yaml. See https://github.com/alexbelgium/hassio-addons/wiki/Add-Environment-variables-to-your-Addon-2 for details.

## "1.42.2.10156-f737b826c-ls284" (2025-11-01)
- Minor bugs fixed

## 1.42.2.10156-f737b826c-ls284 (2025-11-01)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
## "1.42.2.10156-f737b826c-ls283" (2025-10-18)
- Minor bugs fixed

## 1.42.2.10156-f737b826c-ls283 (2025-10-18)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.2.10156-f737b826c-ls282 (2025-10-11)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.2.10156-f737b826c-ls281 (2025-10-04)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.2.10156-f737b826c-ls280 (2025-09-27)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.1.10060-4e8b05daf-ls279 (2025-09-20)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.42.1.10060-4e8b05daf-ls278 (2025-08-16)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
## 1.42.1.10054-f333bdaa8-ls277-3 (2025-08-14)
- Minor bugs fixed
## 1.42.1.10054-f333bdaa8-ls277-2 (2025-08-09)
- Minor bugs fixed

## 1.42.1.10054-f333bdaa8-ls277 (2025-08-09)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.9.9961-46083195d-ls275 (2025-08-01)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
## 1.41.9.9961-46083195d-ls274-14 (2025-07-31)
- Improves boot time
- New option skip_permissions_check to accelerate start

## 1.41.9.9961-46083195d-ls274 (2025-07-25)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.9.9961-46083195d-ls273 (2025-07-18)
- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)
## 1.41.8.9834-071366d65-ls271-2 (2025-07-12)
- Minor bugs fixed
## 1.41.8.9834-071366d65-ls271 (2025-07-12)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.8.9834-071366d65-ls270 (2025-07-05)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.8.9834-071366d65-ls269 (2025-06-13)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.7.9823-59f304c16-ls267-2 (2025-06-07)

- Minor bugs fixed

## 1.41.7.9823-59f304c16-ls267 (2025-06-07)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.7.9823-59f304c16-ls266 (2025-05-31)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.7.9799-5bce000f7-ls265 (2025-05-24)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.6.9685-d301f511a-ls264 (2025-05-03)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.6.9685-d301f511a-ls263 (2025-04-26)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.6.9685-d301f511a-ls262 (2025-04-12)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.5.9522-a96edc606-ls260 (2025-03-29)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.5.9522-a96edc606-ls259 (2025-03-15)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.4.9463-630c9f557-ls257 (2025-03-08)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.4.9463-630c9f557-ls256 (2025-03-01)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.4.9463-630c9f557-ls255 (2025-02-15)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.3.9314-a0bfb8370-ls253 (2025-02-08)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.3.9314-a0bfb8370-ls252 (2025-01-25)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.3.9314-a0bfb8370-ls251 (2025-01-04)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.3.9314-a0bfb8370-ls250 (2024-12-28)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.3.9314-a0bfb8370-ls249-2 (2024-12-22)

- Add support for tuner devices (thanks @Benjamin5896)

## 1.41.3.9314-a0bfb8370-ls249 (2024-12-21)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.3.9292-bc7397402-ls247 (2024-12-14)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.2.9200-c6bbc1b53-ls245 (2024-12-07)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.2.9200-c6bbc1b53-ls244 (2024-11-16)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.1.9057-af5eaea7a-ls242 (2024-11-09)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.1.9057-af5eaea7a-ls241 (2024-10-26)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.0.8994-f2c27da23-ls240 (2024-10-19)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.0.8994-f2c27da23-ls238 (2024-10-05)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.0.8994-f2c27da23-ls237 (2024-09-28)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.41.0.8992-8463ad060-ls235 (2024-09-14)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.5.8921-836b34c27-ls233 (2024-09-07)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.5.8921-836b34c27-ls232 (2024-08-31)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.5.8897-e5987a19d-ls230 (2024-08-24)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.5.8854-f36c552fd-ls228 (2024-08-17)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.4.8679-424562606-ls225 (2024-08-10)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.4.8679-424562606-ls224 (2024-07-27)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.4.8679-424562606-ls223 (2024-07-20)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.4.8679-424562606-ls222 (2024-07-13)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.3.8555-fef15d30c-ls220-2 (2024-07-06)

- Minor bugs fixed

## 1.40.3.8555-fef15d30c-ls220 (2024-07-06)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.3.8555-fef15d30c-ls219 (2024-06-15)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.2.8395-c67dce28e-ls217 (2024-06-01)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.2.8395-c67dce28e-ls216 (2024-05-18)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.2.8395-c67dce28e-ls215 (2024-05-11)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.2.8395-c67dce28e-ls214 (2024-05-04)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.2.8395-c67dce28e-ls213 (2024-04-20)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.1.8227-c0dd5a73e-ls212 (2024-04-13)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.1.8227-c0dd5a73e-ls211 (2024-03-30)

- Update to latest version from linuxserver/docker-plex (changelog : https://github.com/linuxserver/docker-plex/releases)

## 1.40.1.8227-c0dd5a73e-ls210 (2024-03-16)

- Update to latest version from linuxserver/docker-plex

## 1.40.0.7998-c29d4c0c8-ls208 (2024-03-09)

- Update to latest version from linuxserver/docker-plex

## 1.40.0.7998-c29d4c0c8-ls207 (2024-03-02)

- Update to latest version from linuxserver/docker-plex

## 1.40.0.7998-c29d4c0c8-ls206 (2024-02-17)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls203 (2024-02-10)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls202 (2024-02-03)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls201 (2024-01-27)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls200 (2024-01-13)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls198 (2023-12-30)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls197-3 (2023-12-26)

- Minor bugs fixed

## 1.32.8.7639-fb6452ebf-ls197-2 (2023-12-26)

- Minor bugs fixed

## 1.32.8.7639-fb6452ebf-ls197 (2023-12-23)

- Update to latest version from linuxserver/docker-plex

## 1.32.8.7639-fb6452ebf-ls196 (2023-12-09)

- Update to latest version from linuxserver/docker-plex

## 1.32.7.7621-871adbd44-ls194 (2023-11-21)

- Update to latest version from linuxserver/docker-plex

## 1.32.7.7621-871adbd44-ls193 (2023-11-11)

- Update to latest version from linuxserver/docker-plex

## 1.32.7.7621-871adbd44-ls192 (2023-11-04)

- Update to latest version from linuxserver/docker-plex

## 1.32.6.7557-1cf77d501-ls190 (2023-10-28)

- Update to latest version from linuxserver/docker-plex

## 1.32.6.7557-1cf77d501-ls189 (2023-10-20)

- Update to latest version from linuxserver/docker-plex

## 1.32.6.7557-1cf77d501-ls188 (2023-10-14)

- Update to latest version from linuxserver/docker-plex

## 1.32.6.7557-1cf77d501-ls186 (2023-09-30)

- Update to latest version from linuxserver/docker-plex

## 1.32.6.7468-07e0d4a7e-ls183 (2023-09-16)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7349-8f4248874-ls182-5 (2023-09-14)

- Minor bugs fixed
- Fix : using puid/guid

## 1.32.5.7349-8f4248874-ls182 (2023-09-09)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7349-8f4248874-ls181 (2023-09-02)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7349-8f4248874-ls180 (2023-08-19)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7349-8f4248874-ls179 (2023-08-12)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7349-8f4248874-ls178 (2023-08-05)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7349-8f4248874-ls177 (2023-07-29)

- Update to latest version from linuxserver/docker-plex

## 1.32.5.7328-2632c9d3a-ls176 (2023-07-22)

- Update to latest version from linuxserver/docker-plex

## 1.32.4.7195-7c8f9d3b6-ls175 (2023-07-08)

- Update to latest version from linuxserver/docker-plex

## 1.32.4.7195-7c8f9d3b6-ls174 (2023-06-24)

- Update to latest version from linuxserver/docker-plex

## 1.32.3.7192-7aa441827-ls173 (2023-06-17)

- Update to latest version from linuxserver/docker-plex

## 1.32.3.7162-b0a36929b-ls171-2 (2023-06-13)

- Minor bugs fixed
- Reduce backup sizes https://github.com/alexbelgium/hassio-addons/issues/871

## 1.32.3.7162-b0a36929b-ls171 (2023-06-10)

- Update to latest version from linuxserver/docker-plex

## 1.32.2.7100-248a2daf0-ls169 (2023-06-03)

- Update to latest version from linuxserver/docker-plex

## 1.32.2.7100-248a2daf0-ls168 (2023-05-27)

- Update to latest version from linuxserver/docker-plex

## 1.32.1.6999-91e1e2e2c-ls167 (2023-05-13)

- Update to latest version from linuxserver/docker-plex

## 1.32.0.6973-a787c5a8e-ls165 (2023-05-06)

- Update to latest version from linuxserver/docker-plex

## 1.32.0.6973-a787c5a8e-ls164 (2023-04-21)

- Update to latest version from linuxserver/docker-plex

## 1.32.0.6918-6f393eda1-ls161 (2023-04-15)

- Update to latest version from linuxserver/docker-plex

## 1.31.3.6868-28fc46b27-ls160-2 (2023-04-10)

- Minor bugs fixed
- Fix issue with smb

## 1.31.3.6868-28fc46b27-ls160 (2023-04-08)

- Update to latest version from linuxserver/docker-plex

## 1.31.3.6868-28fc46b27-ls159 (2023-03-31)

- Update to latest version from linuxserver/docker-plex

## 1.31.2.6810-a607d384f-ls157 (2023-03-18)

- Update to latest version from linuxserver/docker-plex
- Implement healthcheck

## 1.31.1.6782-77dfff442-ls156 (2023-03-11)

- Update to latest version from linuxserver/docker-plex

## 1.31.1.6733-bc0674160-ls154 (2023-03-04)

- Update to latest version from linuxserver/docker-plex

## 1.31.0.6654-02189b09f-ls153 (2023-02-25)

- Update to latest version from linuxserver/docker-plex

## 1.31.0.6654-02189b09f-ls152 (2023-02-19)

- Update to latest version from linuxserver/docker-plex

## 1.30.2.6563-3d4dc0cce-ls151 (2023-02-11)

- Update to latest version from linuxserver/docker-plex

## 1.30.2.6563-3d4dc0cce-ls150 (2023-01-28)

- Update to latest version from linuxserver/docker-plex

## 1.30.1.6562-915986d62-ls148 (2023-01-14)

- Update to latest version from linuxserver/docker-plex

## 1.30.0.6486-629d58034-ls147 (2022-12-25)

- Update to latest version from linuxserver/docker-plex

## 1.29.2.6364-6d72b0cf6-ls145 (2022-12-01)

- Update to latest version from linuxserver/docker-plex
- WARNING : update to supervisor 2022.11 before installing

## 1.29.2.6364-6d72b0cf6-ls144 (2022-11-19)

- Update to latest version from linuxserver/docker-plex

## 1.29.2.6364-6d72b0cf6-ls143 (2022-11-11)

- Update to latest version from linuxserver/docker-plex

## 1.29.1.6316-f4cdfea9c-ls142 (2022-11-05)

- Update to latest version from linuxserver/docker-plex

## 1.29.1.6316-f4cdfea9c-ls141 (2022-11-02)

- Update to latest version from linuxserver/docker-plex

## 1.29.1.6316-f4cdfea9c-ls140 (2022-10-25)

- Update to latest version from linuxserver/docker-plex

## 1.29.1.6316-f4cdfea9c-ls139 (2022-10-22)

- Update to latest version from linuxserver/docker-plex

## 1.29.1.6313-f4cdfea9c-ls135 (2022-10-20)

- Update to latest version from linuxserver/docker-plex

## 1.29.0.6244-819d3678c-ls134 (2022-09-29)

- Update to latest version from linuxserver/docker-plex

## 1.28.2.6151-914ddd2b3-ls133 (2022-09-28)

- Update to latest version from linuxserver/docker-plex

## 1.28.2.6151-914ddd2b3-ls132 (2022-09-22)

- Update to latest version from linuxserver/docker-plex

## 1.28.2.6151-914ddd2b3-ls131 (2022-09-09)

- Update to latest version from linuxserver/docker-plex

## 1.28.2.6151-914ddd2b3-ls130 (2022-09-01)

- Update to latest version from linuxserver/docker-plex

## 1.28.2.6106-44a5bbd28-ls129 (2022-08-30)

- Update to latest version from linuxserver/docker-plex

## 1.28.1.6104-788f82488-ls128 (2022-08-18)

- Update to latest version from linuxserver/docker-plex

## 1.28.0.5999-97678ded3-ls126 (2022-08-04)

- Update to latest version from linuxserver/docker-plex

## 1.27.2.5929-a806c5905-ls125 (2022-07-19)

- Update to latest version from linuxserver/docker-plex

## 1.27.2.5929-a806c5905-ls124 (2022-07-14)

- Update to latest version from linuxserver/docker-plex

## 1.27.2.5929-a806c5905-ls123 (2022-07-07)

- Update to latest version from linuxserver/docker-plex

## 1.27.1.5916-6b0e31a64-ls121 (2022-06-25)

- Update to latest version from linuxserver/docker-plex

## 1.27.0.5897-3940636f2-ls120 (2022-06-16)

- Update to latest version from linuxserver/docker-plex

## 1.26.2.5797-5bd057d2b-ls118 (2022-06-02)

- Update to latest version from linuxserver/docker-plex

## 1.26.2.5797-5bd057d2b-ls117 (2022-05-26)

- Update to latest version from linuxserver/docker-plex

## 1.26.1.5798-99a4a6ac9-ls115 (2022-05-19)

- Update to latest version from linuxserver/docker-plex

## 1.26.1.5798-99a4a6ac9-ls114 (2022-05-17)

- Update to latest version from linuxserver/docker-plex

## 1.26.0.5715-8cf78dab3-ls113 (2022-05-11)

- Update to latest version from linuxserver/docker-plex

## 1.26.0.5715-8cf78dab3-ls112 (2022-05-03)

- Update to latest version from linuxserver/docker-plex

## 1.26.0.5715-8cf78dab3-ls111 (2022-04-22)

- Update to latest version from linuxserver/docker-plex

## 1.25.9.5721-965587f64-ls110 (2022-04-19)

- Update to latest version from linuxserver/docker-plex

## 1.25.9.5721-965587f64-ls109 (2022-04-07)

- Update to latest version from linuxserver/docker-plex

## 1.25.8.5663-e071c3d62-ls107 (2022-03-24)

- Update to latest version from linuxserver/docker-plex
- Add codenotary sign

## 1.25.7.5604-980a13e02-ls106 (2022-03-17)

- Update to latest version from linuxserver/docker-plex

## 1.25.6.5577-c8bd13540-ls104 (2022-03-08)

- Update to latest version from linuxserver/docker-plex

## 1.25.6.5577-c8bd13540-ls103 (2022-02-22)

- Update to latest version from linuxserver/docker-plex

## 1.25.5.5492-12f6b8c83-ls101 (2022-02-08)

- Update to latest version from linuxserver/docker-plex

## 1.25.4.5487-648a8f9f9-ls100 (2022-02-02)

- Update to latest version from linuxserver/docker-plex

## 1.25.4.5468-989df2310-ls99 (2022-01-31)

- Update to latest version from linuxserver/docker-plex

## 1.25.3.5409-f11334058-ls98 (2022-01-25)

- Update to latest version from linuxserver/docker-plex

## 1.25.3.5409-f11334058-ls97 (2022-01-15)

- Update to latest version from linuxserver/docker-plex

## 1.25.3.5385-f05b712b6-ls96 (2022-01-12)

- Update to latest version from linuxserver/docker-plex
- "host_network": true to enable UPNP, chromecast, ...

## 1.25.2.5319-c43dc0277-ls95 (2022-01-11)

- Update to latest version from linuxserver/docker-plex

## 1.25.2.5319-c43dc0277-ls94 (2022-01-04)

- Update to latest version from linuxserver/docker-plex

## 1.25.2.5319-c43dc0277-ls92 (2021-12-14)

- Update to latest version from linuxserver/docker-plex
- New standardized logic for Dockerfile build and packages installation

## 1.25.1.5286-34f965be8-ls91 (2021-12-07)

- Update to latest version from linuxserver/docker-plex
- localdisks: sda1 #put the hardware name of your drive to mount separated by commas, or its label. ex. sda1, sdb1, MYNAS...

## 1.25.0.5282-2edd3c44d-ls89 (2021-12-02)

- Update to latest version from linuxserver/docker-plex
- Allow mounting local drives by label. Just pust the label instead of sda1 for example

## 1.24.5.5173-8dcc73a59-ls83 (2021-10-28)

- Update to latest version from linuxserver/docker-plex
- SMB : accepts several disks separated by commas mounted in /mnt/$sharename

## 1.24.4.5081-e362dc1ee-ls79 (2021-10-13)

- Update to latest version from linuxserver/docker-plex
- Allow mounting of devices up to sdg2

## 1.24.3.5033-757abe6b4-ls75 (2021-09-21)

- Update to latest version from linuxserver/docker-plex

## 1.24.2.4973-2b1b51db9-ls73 (2021-09-09)

- Update to latest version from linuxserver/docker-plex

## 1.24.1.4931-1a38e63c6-ls70 (2021-08-24)

- Update to latest version from linuxserver/docker-plex

## 1.24.0.4930-ab6e1a058-ls68 (2021-08-14)

- Update to latest version from linuxserver/docker-plex

## 1.23.6.4881-e2e58f321-ls65 (2021-07-30)

- Update to latest version from linuxserver/docker-plex

## 1.23.5.4862-0f739d462-ls64 (2021-07-24)

- Update to latest version from linuxserver/docker-plex

## 1.23.5.4841-549599676-ls63 (2021-07-21)

- Update to latest version from linuxserver/docker-plex

## 1.23.4.4805-186bae04e-ls61 (2021-07-13)

- Update to latest version from linuxserver/docker-plex

## 1.23.3.4707-ebb5fe9f3-ls58 (2021-06-22)

- Update to latest version from linuxserver/docker-plex

## nightly-0.1.0.515-ls41 (2021-06-22)

- Update to latest version from linuxserver/docker-prowlarr

## 1.23.3.4707-ebb5fe9f3-ls57 (2021-06-22)

- Update to latest version from linuxserver/docker-plex

## 1.23.2.4656-85f0adf5b-ls54 (2021-06-06)

- Update to latest version from linuxserver/docker-plex

## 1.23.2.4625-a83d2d0f9-ls52 (2021-06-03)

- Update to latest version from linuxserver/docker-plex

## 1.23.1.4602-280ab6053-ls51 (2021-05-28)

- Update to latest version from linuxserver/docker-plex

## 1.23.1.4571-6119e8eed-ls50 (2021-05-26)

- Update to latest version from linuxserver/docker-plex

## 1.22.3.4523-d0ce30438-ls48 (2021-05-19)

- Update to latest version from linuxserver/docker-plex

## 1.22.3.4523-d0ce30438-ls47 (2021-05-14)

- Update to latest version from linuxserver/docker-plex

## 1.22.3.4392-d7c624def-ls46 (2021-05-12)

- Update to latest version from linuxserver/docker-plex

## 1.22.3.4392-d7c624def-ls45 (2021-05-05)

- Update to latest version from linuxserver/docker-plex
