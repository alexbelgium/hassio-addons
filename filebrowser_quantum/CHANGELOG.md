 
## 2.2.2 (2027-01-02)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 2.1.1.2 (2026-12-28)

- OIDC login now works behind an HTTPS reverse proxy that forwards to the published port: the `X-Forwarded-Proto` header sent by that proxy is passed on to FileBrowser instead of being replaced with `http`, so FileBrowser builds an `https` redirect URL. Without such a header nothing changes (#3464)

## 2.1.1.1 (2026-12-27)

- Security: other add-ons could still open FileBrowser without a password on its internal ports 8080 and 8072. Port 8080 now answers only inside the add-on. With `auth_method: noauth`, port 8072 does too unless it is published in the Network settings. The sidebar panel and the published port are unchanged
- If another add-on (a reverse proxy, for example) opens FileBrowser on port 8080, point it to 8072 and set `auth_method` to `password`

## 2.1.1 (2026-12-26)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
## 2.1.0.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 2.1.0 (2026-11-28)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
## 2.0.2.2 (2026-11-17)

- Security: warn in the startup log and README when `auth_method` is `noauth` while port 8071 is published. No default changed.

 
## 2.0.2.1 (06-11-2026)
- Re-enable the sidebar panel for non-admin Home Assistant users (panel_admin set back to false, see issue #3200)
- Note: with the default `auth_method: noauth`, visitors have full access to the files the add-on can see. To restrict non-admin users, set the add-on's `auth_method` option to `password`, restart it, secure the admin password, and create a separate restricted user inside the add-on (Settings > User management). Have non-admin users sign in with the restricted account, and do not share the admin credentials.
 
## 2.0.2 (2026-10-24)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 2.0.1 (2026-10-16)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 2.0.0.2 (2026-10-11)
- Remove the empty band above the search bar in the Home Assistant app (portrait): 2.0 padded its header for the phone status bar, which HA already does. The top inset is set to 0 on ingress only.

## 2.0.0.1 (2026-10-11)
- ⚠️ **Back up before updating.** FileBrowser 2.0 changes the config format and the database. This add-on converts both automatically, but you should first create a Home Assistant backup of the add-on, or copy `/addon_configs/*filebrowser_quantum*/` (`config.yaml` and `database.db`). Your 1.x `database.db` is left untouched, but downgrading after the migration loses any changes made in 2.0.
- Fix startup on 2.0.0, for fresh installs and upgrades (#3109).
  - The add-on now writes the v2 config format: `http.port`, `http.listen`, `http.baseURL` and `server.database.path`.
  - The deprecated `FILEBROWSER_DATABASE` variable is dropped.
- Upgrade from 1.x: `/config/config.yaml` is converted in place. A backup is saved as `config.yaml.v1.bak`.
  - Keys that 2.0 moved are now under `http:`.
  - Keys that 2.0 removed are dropped: `userDefaults`, source `conditionals` and `indexingIntervalMinutes`, rule `fileNames` and `folderNames`, `trustedHeaders` and `exiftoolPath`.
  - Everything else is kept, including extra sources and auth/OIDC settings.
  - Users, shares and settings in `/config/database.db` are migrated to `/config/database.sqlite` on first start.
- `http.trustProxyHeaders` is set to `true`, because the add-on always runs behind nginx on a subpath.
- The container healthcheck now checks FileBrowser directly on port 8080 instead of an nginx stub.
- Direct access on port 8071 no longer passes on a client-supplied `X-Forwarded-For`, so the IP-based login lockout cannot be bypassed now that proxy headers are trusted. Ingress keeps the forwarded chain.

## 2.0.0 (2026-10-10)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
- Local disks: `localdisks` can now mount a single folder of a disk with `disk/folder` (e.g. `sda1/public` or `NAS/public`, mounted at `/mnt/<disk>/<folder>`). Existing values are unchanged.
- Breaking change : only appears in ingress for admins
- Migrate legacy add-on configuration map names to current app configuration terminology.
 
## 1.5.6 (2026-09-05)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 1.5.3.3 (2026-08-31)
- Complete the iOS companion app fix from 1.5.3.2. The "no preview available"
  screen -- what you get for a `.zip`, `.bin` or anything else FileBrowser
  cannot render -- offers its Download and "Open file" buttons as new-tab
  links, and so does the share list in settings. The app hands every new tab
  to an external browser, which carries no ingress session, so those answered
  401. Those two buttons and the settings share links now stay in the panel
  when running in the companion app, and open a new tab as before in a normal
  browser -- as does a cmd/ctrl/shift-click anywhere, which is left alone.
  Download also saves the file instead of displaying it, which 1.5.3.2 only
  fixed for the download button in the file list. Links the app opens without
  a link element, such as the public-share sidebar download, are still
  affected.
 
## 1.5.3.2 (2026-08-30)
- Fix Download in the Home Assistant iOS companion app (iOS 17 and later),
  where a file opened and showed its content with no way to save it.
  FileBrowser downloads by clicking a link that carries no `download`
  attribute, and the app's WKWebView only turns a click into a real download
  when that attribute is present, so inside the ingress panel the file was
  simply rendered. The ingress filter now adds the attribute to FileBrowser's
  own download link. "Open file" still opens, and the public-share sidebar's
  own download button is not covered. Desktop browsers already downloaded
  these and are unchanged, as is direct access on port 8071.
 
## 1.5.3.1 (2026-08-29)
- Fix "open parent directory" in Tools -> File Size Analyzer under Home
  Assistant ingress. FileBrowser opened the parent folder in a new tab, which
  lands on the raw ingress URL with no Home Assistant frontend around it to
  keep the ingress session alive, so the new tab answered 401 instead of
  showing the folder. The ingress vhost now turns that popup into a navigation
  of the panel itself. The same fix covers the other tool views and the "go to
  item" action on search results, which open a new tab the same way. Download
  and preview popups, links pointing out of the add-on, and direct access on
  port 8071 are unchanged.
 
## 1.5.3 (2026-08-29)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 1.5.2 (2026-08-22)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 1.5.1.2 (2026-08-19)
- Fix direct access on port 8071, which was broken in 1.5.1.1: the root
  redirect pointed at the container-internal port 8072 instead of the
  published one, and the page it led to referenced assets under a path the
  add-on did not serve, so every asset returned 404. Requests are now passed
  through unchanged, with the bare root and the two previously documented
  `/filebrowser_quantum` URLs redirected to the app's configured base path.

## 1.5.1.1 (2026-08-16)
- Expose the web UI on host port 8071, reachable at `<your-ip>:8071`
  (redirects to `/filebrowser_quantum/`). Direct access is served by a new,
  separate nginx vhost that proxies to the same backend Ingress already uses;
  Ingress itself, and the app's own base URL, are unchanged.

## 1.5.1 (2026-08-08)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
 
## 1.5.0 (2026-07-22)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
## 1.4.0-2 (16-07-2026)
- Minor bugs fixed
 
## 1.4.0 (2026-06-20)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
## 1.3.3-8 (2026-06-03)
- Add `default_user_scope` option: sets the FileBrowser source path and default user scope (must be an existing absolute directory path, defaults to `/`)

- Allow config persistence

## 1.3.3 (2026-05-19)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.3.2 (2026-05-16)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.3.1 (2026-05-02)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.3.0 (2026-04-23)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.2.4 (2026-04-04)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.2.3 (2026-03-28)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.2.2 (2026-03-14)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.2.1 (2026-02-28)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.1.3 (2026-02-23)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.1.2 (2026-02-14)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.1.1 (2026-01-13)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.1.0 (2026-01-10)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.1.6b0 (2026-01-08)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.1.5b0 (2026-01-03)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)

## 1.2.0 (2025-12-28)
- Update to latest version from gtsteffaniak/filebrowser (changelog : https://github.com/gtsteffaniak/filebrowser/releases)
# Changelog

## 1.1.0
- Initial FileBrowser Quantum add-on.
