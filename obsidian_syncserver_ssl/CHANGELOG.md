 
## 3.5.4.3 (2026-12-23)
- Fixed: the add-on did not start (3.5.4.2), or started without HTTPS (before), when the certificate or private key in `/ssl` was readable by root only
 
## 3.5.4.2 (2026-12-22)
- Updated: CouchDB 3.5.4. Versions 3.5.3 to 3.5.4.1 of this add-on still contained CouchDB 3.5.2, only the version number had changed
- Fixed: CouchDB is shut down cleanly when the add-on stops, instead of being killed
 
## 3.5.4.1 (2026-12-22)
- Fixed: the add-on stopped with "CouchDB exited during startup" when CouchDB needed more than about 5 seconds to start
 
## 3.5.4-nouveau (2026-12-19)
- Update to latest version from library/couchdb
 
## 3.5.3-nouveau (2026-10-16)
- Update to latest version from library/couchdb
 
## 3.5.2.1 (2026-08-13)
- Update to latest version from library/couchdb
- Upstream tag : 3.5.2.1-nouveau
## 3.5.2 (12-08-2026)
- Minor bugs fixed
# Changelog


## 3.5.2

- Initial release wrapping couchdb:3.5.2 as an Obsidian Self-hosted LiveSync backend with native HTTPS
- Serves HTTPS on port 6984 using certificates supplied in /ssl, so mobile Obsidian can sync
- Validates the certificate before starting: presence, PEM parsing, expiry, and certificate/key match, each reported with its specific cause
- Logs the certificate's covered hostnames and expiry date
- Applies the CouchDB configuration LiveSync requires on every start: single-node cluster, CORS for Obsidian app origins, mandatory authentication, 4 GB max request size, 50 MB max document size
- Creates the vault database automatically
- Generates and persists a strong admin password when none is set
- Stores data under /config/obsidian-syncserver/data so it survives reinstalls and is included in Home Assistant backups
