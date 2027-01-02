 
## 3.8.57 (2027-01-02)
- Update to latest version from cheaper-inference/OmniRoute (changelog : https://github.com/cheaper-inference/OmniRoute/releases)
 
## 3.8.56 (2026-12-26)
- Update to latest version from cheaper-inference/OmniRoute (changelog : https://github.com/cheaper-inference/OmniRoute/releases)
## 3.8.54.2 (2026-12-23)

- The direct port now also answers on IPv6, when the host has it. Connections to the IPv6 address of Home Assistant were refused before

## 3.8.54.1 (2026-12-22)

- The ingress port now answers only Home Assistant. Other add-ons could reach it before. The sidebar panel and the direct port are unchanged

 
## 3.8.54 (2026-11-21)
- Update to latest version from cheaper-inference/OmniRoute (changelog : https://github.com/cheaper-inference/OmniRoute/releases)
 
## 3.8.53 (2026-11-06)
- Update to latest version from cheaper-inference/OmniRoute (changelog : https://github.com/cheaper-inference/OmniRoute/releases)
# Changelog

## 3.8.52.1 (06-11-2026)

- Fix login page returning a JSON 401 (AUTH_001) through ingress and port 20128: the middleware matchers are now prefixed with the ingress base path (#3204)

## 3.8.52 (2026-10-22)

- Initial release of OmniRoute add-on
- Upstream version 3.8.52 from cheaper-inference/OmniRoute
- OpenAI-compatible gateway and proxy supporting multi-provider routing, load balancing, and fallbacks
- Full Home Assistant Ingress integration with bundled NGINX reverse proxy
- Optional direct port 20128 (disabled by default) for external OpenAI API clients, coding tools, and direct web access
- Persistent configuration and SQLite database mapped to HA add-on config directory
- Multi-architecture support for amd64 and aarch64
