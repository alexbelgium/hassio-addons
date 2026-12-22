#!/usr/bin/env bash
# Run an add-on image with your working-tree changes, next to a fake Supervisor, and check who can
# reach it. Needs Docker (cloud containers have it; the Home Assistant host does not: use
# image_rootfs.sh there).
#
#   run_image.sh <addon> [--full] [options.json]
#
# Default: the published amd64 image with your rootfs/ (if any) copied over it. Fast, but it does not
# test the Dockerfile or files outside rootfs/. --full builds the Dockerfile for amd64 with CI's preparation steps; the scripts
# named in MODULES come from master, as in CI. In a cloud session it can stop on a download the network policy refuses.
# options.json overrides the config.yaml option defaults.
# The add-on's /config, /data, /share, /media and /ssl are kept in $WORK between runs: put old user
# data there first to test an upgrade, with the old options as options.json (data/options.json is
# rewritten on every run), and run twice to test a second boot.
#
# Prints HTTP results for the ingress port as the Supervisor and as another container (which must
# not get in), and for the direct ports. Leaves the containers running: docker logs/exec addon_test.
# One add-on at a time. Exit 1: the container stopped, ingress gave no answer or an
# error to the Supervisor, or (without ingress) no direct port answered.
set -euo pipefail

ADDON="${1:?usage: run_image.sh <addon> [--full] [options.json]}"; ADDON="${ADDON%/}"; shift
FULL=false; [ "${1:-}" = --full ] && { FULL=true; shift; }
OPTS="${1:-}"; [ -z "$OPTS" ] || OPTS="$(realpath "$OPTS")"
cd "$(git rev-parse --show-toplevel)"
[ -f "$ADDON/config.yaml" ] || { echo "no $ADDON/config.yaml" >&2; exit 1; }
WORK="${WORK:-/tmp/run_image/$ADDON}"
MIRROR=https://mirror.gcr.io # Docker Hub refuses anonymous pulls from shared cloud addresses
docker info > /dev/null 2>&1 || {
    echo "Docker is not running. Start it: dockerd --registry-mirror=$MIRROR > /tmp/dockerd.log 2>&1 &" >&2; exit 2; }

# The previous test must not keep running on the files rewritten below
docker rm -f addon_test addon_test_supervisor > /dev/null 2>&1 || true
mkdir -p "$WORK"/{config,data,share,media,ssl}
rm -rf "$WORK/src"; mkdir "$WORK/src"
git ls-files -co --exclude-standard -z | while IFS= read -r -d '' path; do if [ -e "$path" ] || [ -L "$path" ]; then printf '%s\0' "$path"; fi; done |
    tar --null -T - -cf - | tar -xf - -C "$WORK/src"
(cd "$WORK/src" && bash .github/scripts/resolve_symlinks.sh)

# Everything the fake Supervisor and the checks need from config.yaml
python3 - "$ADDON" "$WORK" "$OPTS" <<'PY'
import json, sys, yaml
addon, work, opts = sys.argv[1:]
c = yaml.safe_load(open(f"{addon}/config.yaml"))
o = {**(c.get("options") or {}), **(json.load(open(opts)) if opts else {})}
json.dump(o, open(f"{work}/data/options.json", "w"))
# For ingress_port 0 Supervisor picks a free port and tells the add-on
port = (c.get("ingress_port", 8099) or 62080) if c.get("ingress") else None
entry = "/api/hassio_ingress/TESTTOKEN"
json.dump({"slug": f"local_{c['slug']}", "name": c["name"], "version": str(c["version"]), "state": "started",
           "ingress": bool(port), "ingress_port": port or 8099, "ingress_entry": entry, "ingress_url": entry + "/",
           "ip_address": "172.30.33.10", "hostname": "addon-test", "options": o, "arch": "amd64", "machine": "generic-x86-64",
           "network": c.get("ports") or {}, "supervisor": "test", "homeassistant": "test", "timezone": "Etc/UTC"},
          open(f"{work}/info.json", "w"))
open(f"{work}/env", "w").writelines(f"{k}={v}\n" for k, v in (c.get("environment") or {}).items())
open(f"{work}/vars", "w").write("\n".join([c["image"].replace("{arch}", "amd64"), str(c["version"]), str(port or ""), "--init" if c.get("init", True) else "",
    " ".join(p.split("/")[0] for p in (c.get("ports") or {}) if not p.endswith("/udp"))]) + "\n")
PY
{ read -r IMAGE; read -r VERSION; read -r INGRESS; read -r INIT; read -r PORTS; } < "$WORK/vars"

src="$WORK/src/$ADDON"
if $FULL; then
    cp "$WORK"/src/.templates/{ha_automodules,ha_autoapps,ha_entrypoint,bashio-standalone,ha_lsio}.sh "$src/"
    base=$(python3 -c 'import sys,yaml,glob
f=[p for n in ("json","yaml","yml") for p in glob.glob(f"{sys.argv[1]}/build.{n}")]
print((yaml.safe_load(open(f[0])).get("build_from") or {}).get("amd64","") if f else "")' "$src")
    args=(--build-arg BUILD_ARCH=amd64 --build-arg BUILD_VERSION="$VERSION")
    if [ -f ~/.ccr/agent-proxy-ca.crt ]; then
        # Cloud session: HTTPS inside a build goes through a proxy whose CA the base must trust, and
        # which refuses the bashio download (403): take bashio from a published image instead.
        # Added to every stage, and without RUN because a base image can have a non-root user
        mkdir -p "$src"/.ccr/{etc/ssl/certs,usr/local/share/ca-certificates,usr/bin}
        cp ~/.ccr/ca-bundle.crt "$src/.ccr/etc/ssl/certs/ca-certificates.crt"
        cp ~/.ccr/agent-proxy-ca.crt "$src/.ccr/usr/local/share/ca-certificates/"
        ln -s /usr/lib/bashio/bashio "$src/.ccr/usr/bin/bashio"
        printf '%s\n' 'COPY --from=ghcr.io/alexbelgium/requestrr-amd64:latest /usr/lib/bashio /usr/lib/bashio' \
            'COPY .ccr/ /' > "$WORK/cloud_stage"
        sed -i "/^FROM /r $WORK/cloud_stage" "$src/Dockerfile"
        args+=(--network host --build-arg HTTPS_PROXY="$HTTPS_PROXY" --build-arg https_proxy="$HTTPS_PROXY")
    fi
    [ -n "$base" ] && args+=(--build-arg BUILD_FROM="$base")
    docker build -t addon_test "${args[@]}" "$src"
else
    # COPY cannot remove what the published image has, so delete what the branch deleted
    # (rootfs can be a link to another add-on's)
    root=$(realpath -m --relative-to=. "$ADDON/rootfs")
    gone=$(git diff -z --name-only --no-renames --diff-filter=D "$(git merge-base origin/master HEAD)" -- "$root" |
        python3 -c 'import json,sys
names = [n[len(sys.argv[1]):] for n in sys.stdin.read().split("\0") if n]
print("RUN " + json.dumps(["rm", "-f"] + names) if names else "")' "$root")
    copy=""
    if [ -d "$src/rootfs" ]; then
        copy="COPY rootfs/ /"
        # Many scripts are 0644 in git and made executable by the Dockerfile, which does not run here
        find "$src/rootfs" -type f -exec sh -c 'for f; do head -c 2 "$f" | grep -q "^#!" && chmod +x "$f"; done; :' _ {} +
    fi
    printf 'FROM %s:latest\n%s\n%s\n' "$IMAGE" "$gone" "$copy" | docker build -q --pull -t addon_test -f - "$src"
fi

docker network inspect addon_test > /dev/null 2>&1 ||
    docker network create --subnet 172.30.32.0/23 --gateway 172.30.32.1 addon_test > /dev/null
cat > "$WORK/supervisor.py" <<'PY'
import json
from http.server import BaseHTTPRequestHandler, HTTPServer
class H(BaseHTTPRequestHandler):
    def do_GET(self):
        info = json.load(open("/w/info.json"))
        # bashio reads options from here, not from options.json
        data = info["options"] if self.path.endswith("/options/config") else info if self.path.endswith("info") else {}
        self.send_response(200); self.send_header("Content-Type", "application/json"); self.end_headers()
        self.wfile.write(json.dumps({"result": "ok", "data": data}).encode())
    do_POST = do_GET
HTTPServer(("", 80), H).serve_forever()
PY
docker run -d --name addon_test_supervisor --network addon_test --ip 172.30.32.2 --network-alias supervisor \
    -v "$WORK:/w:ro" python:3-alpine python /w/supervisor.py > /dev/null
# An add-on that starts before the fake Supervisor answers runs in standalone mode, without ingress
for i in $(seq 1 30); do
    docker exec addon_test_supervisor nc -z 127.0.0.1 80 && break
    [ "$i" -lt 30 ] || { echo "the fake Supervisor does not answer: docker logs addon_test_supervisor" >&2; exit 1; }
    sleep 0.5
done
vols=(); for d in config data share media ssl; do vols+=(-v "$WORK/$d:/$d"); done
# shellcheck disable=SC2086 # --init or nothing, as Supervisor does from the "init" key
docker run -d $INIT --name addon_test --network addon_test --ip 172.30.33.10 --hostname addon-test \
    --env-file "$WORK/env" -e SUPERVISOR_TOKEN=test -e TZ=Etc/UTC "${vols[@]}" addon_test > /dev/null

get() { # <supervisor|other> <port>: HTTP status, or the connection error
    local py='import sys,http.client as h,urllib.request as u,urllib.error as e
class N(u.HTTPRedirectHandler):
    def redirect_request(self,*a): return None
try: print(u.build_opener(N).open(sys.argv[1],timeout=5).status)
except e.HTTPError as x: print(x.code)
except (ConnectionResetError,h.HTTPException): print("connected, but not HTTP")
except Exception as x: print("no answer:",getattr(x,"reason",x))'
    if [ "$1" = supervisor ]; then docker exec addon_test_supervisor python -c "$py" "http://172.30.33.10:$2/"
    else docker run --rm --network addon_test python:3-alpine python -c "$py" "http://172.30.33.10:$2/"; fi
}
probe="${INGRESS:-${PORTS%% *}}"
if [ -n "$probe" ]; then
    for _ in $(seq 1 "${WAIT:-60}"); do
        [ "$(docker inspect -f '{{.State.Running}}' addon_test)" = true ] || break
        case "$(get supervisor "$probe")" in no\ answer* | 502) sleep 1 ;; *) break ;; esac
    done
fi
echo "== container: $(docker inspect -f '{{.State.Status}} exit={{.State.ExitCode}}' addon_test) (image: $($FULL && echo "full build" || echo "published + your rootfs/; Dockerfile and other files NOT tested")) =="
docker logs addon_test 2>&1 | grep -iE 'error|fatal|unbound|not found|denied|exiting [1-9]' | head -20 || true
rc=0; [ "$(docker inspect -f '{{.State.Running}}' addon_test)" = true ] || rc=1
if [ -n "$INGRESS" ]; then
    r=$(get supervisor "$INGRESS"); [[ "$r" == [23]?? || "$r" == 401 ]] || rc=1 # 401: the app has its own login
    echo "ingress $INGRESS as the Supervisor:   $r"
    r=$(get other "$INGRESS")
    echo "ingress $INGRESS as another container: $r$([[ "$r" == 403 || "$r" == no* ]] || echo '   <- open to every add-on unless the app has its own login')"
fi
up=false
for p in $PORTS; do r=$(get other "$p"); echo "direct $p: $r"; [[ "$r" == no* ]] || up=true; done
[ -n "$INGRESS" ] || [ -z "$PORTS" ] || $up || rc=1
echo "clean up: docker rm -f addon_test addon_test_supervisor; docker network rm addon_test; rm -rf $WORK"
exit "$rc"
