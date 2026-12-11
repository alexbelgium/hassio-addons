# Transitional Selkies compatibility

This is temporary compatibility for the LinuxServer Selkies 2.3 migration
(see #3347, #3348 and #3349). It covers Chromium, Brave, Webtop KDE, Webtop XFCE,
Joplin Desktop and Calibre. Claude Desktop already has its own release-specific
fix; do not overwrite its application-launch settings with the generic ones.

## How to choose the path

The actual installed base image, not its add-on version or architecture, decides:
- If /defaults/default.conf exists, keep the legacy nginx/KasmVNC/Selkies
  stack. The shared HTTP listener avoids a duplicate nginx default_server
  when ingress and direct HTTP use the same port. The VNC rewrite is conditional
  on the Home Assistant ingress path header, not used to bypass authentication.
- If the template is absent and svc-selkies runs the native selkies session
  command, use native HTTP/WebSockets and skip all nginx setup. The native
  server must serve from root because Supervisor strips the ingress prefix.
- With the stock native startwm marker, enable SELKIES_WM before service exec;
  seed missing autostart files before the custom PID1 starts parallel services,
  without overwriting user autostart. Custom window managers remain unchanged.

| Add-on | HA ingress / native HTTP | Direct HTTPS |
| --- | ---: | ---: |
| Chromium | 3000 | 3001 |
| Brave | 8099 | 3001 |
| Webtop KDE / XFCE | 3000 | 3001 |
| Joplin Desktop | 3000 | 3001 |
| Calibre | 8080 | 8181 |

Existing host port mappings are unchanged. Calibre content-server port 8081 and
wireless port 9090 are separate. A configured PASSWORD also applies to ingress
when it shares the direct listener (or uses native Selkies). Never disable
authentication to make ingress work. Do not override CUSTOM_PORT, SUBFOLDER or
SELKIES_SUBFOLDER on a native HA ingress listener. The old browser DevTools
proxy on 9221 is only available with legacy nginx.

The shared scripts live in browser_chromium/rootfs/etc/cont-init.d/90-ingress.sh
and 90-ssl.sh. Brave and XFCE inherit rootfs by symlink, while KDE, Joplin and
Calibre share the relevant scripts through file symlinks. The build workflow
materializes these links before Docker builds.

## TODO(selkies-legacy): remove compatibility

Remove the legacy branch only when **every supported upstream image and
architecture** has been verified to use native Selkies, including the pinned
Webtop XFCE image (currently KasmVNC). Do not remove it based on the latest
upstream tag alone.

After that verification:

- Delete the legacy nginx ingress/template and VNC sub_filter/map code,
  the legacy nginx readiness wait and legacy certificate rewrite.
- Remove unused nginx includes and nginx package installation from the affected
  Dockerfiles, and the old CUSTOM_WS_PORT/CWS plumbing in shared 20-folders.sh.
  Review the existing browser DevTools option separately before dropping it.
- Reconcile the remaining native ingress helper with Claude Desktop's scripts
  and remove symlink duplication where appropriate.
- Retain native TLS ownership and native window-manager initialization until
  startup ordering is proven correct on the custom ha_entrypoint.sh PID1 path.
  Do not simply delete the WM export: #3349 demonstrated the empty-desktop risk.
- Keep host mappings and Calibre's 8080/8181 ports intact. Review authentication
  before removing any compatibility code.

Run bash .github/scripts/test_selkies_compat.sh, build both supported architectures
and test real HA ingress, direct HTTPS, password authentication, custom TLS,
X11/Wayland streaming and application autostart. Fixture tests alone do not
prove the real upstream images run correctly.
