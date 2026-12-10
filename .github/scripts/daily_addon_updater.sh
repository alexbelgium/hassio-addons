#!/usr/bin/env bash
# Daily upstream check for a chosen list of add-ons (.github/workflows/daily_addon_updater.yaml).
#
# The weekly addons_updater add-on (addons_updater/rootfs/etc/cont-init.d/99-run.sh) keeps
# updating every add-on. This script repeats its github/gitlab/codeberg logic for the few
# add-ons whose users need upstream fixes faster, and writes exactly the same changes, so the
# two never disagree: the next weekly run sees updater.json already current and does nothing.
#
# Usage:
#   daily_addon_updater.sh check ADDON...   Print a JSON array of the add-ons that have a newer
#                                          upstream release: [{addon, current, upstream, version}]
#   daily_addon_updater.sh apply ADDON UPSTREAM
#                                          Write the update to ADDON's files and print the commit
#                                          subject. Run from the repository root.
#   daily_addon_updater.sh build ADDON     Test-build ADDON (amd64) in a scratch copy of the
#                                          repository, as the builders do.
#
# Needs: bash, jq, python3 with lastversion and awesomeversion, docker (build only).
# GITHUB_API_TOKEN, when set, is used by lastversion to avoid the anonymous rate limit.
set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel)"
HA_VERSION="$REPO_ROOT/addons_updater/rootfs/usr/bin/ha_version.py"
DATE="$(date -u +%Y-%m-%d)"

log() { echo "$*" >&2; }

# Add-on slugs come from a workflow input: accept plain directory names only
valid_addon() {
    [[ "$1" =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] && [ -f "$REPO_ROOT/$1/updater.json" ]
}

# Same helpers as addons_updater
config_version() {
    local folder="$1"
    if [ -f "$folder/config.json" ]; then
        jq -r '.version // empty' "$folder/config.json"
    elif [ -f "$folder/config.yaml" ]; then
        sed -n 's/^version:[[:space:]]*//p' "$folder/config.yaml" \
            | head -n 1 \
            | sed -e 's/[[:space:]]*#.*$//' -e 's/^"//' -e 's/"$//' \
            | sed -e "s/^'//" -e "s/'$//"
    fi
}

sed_pattern() { printf '%s' "$1" | sed -e 's/[]\/$*.^[]/\\&/g'; }
sed_replacement() { printf '%s' "$1" | sed -e 's/[\/&]/\\&/g'; }

# Latest upstream tag for one add-on, as addons_updater computes it for git forges.
# Prints nothing when the source is not supported here or no release is found.
latest_upstream() {
    local updater="$1" source upstream beta fulltag havingasset filter exclude repo
    local -a args
    source="$(jq -r '.source // ""' "$updater")"
    upstream="$(jq -r '.upstream_repo // ""' "$updater")"
    beta="$(jq -r '.github_beta // "false" | tostring' "$updater")"
    fulltag="$(jq -r '.github_fulltag // "false" | tostring' "$updater")"
    havingasset="$(jq -r '.github_havingasset // "false" | tostring' "$updater")"
    filter="$(jq -r '.github_tagfilter // "" | tostring' "$updater")"
    exclude="$(jq -r '.github_exclude // "" | tostring' "$updater")"

    case "$source" in
        github | gitlab | bitbucket | pip | sf | wordpress | gitea)
            args=(--at "$source"); repo="$upstream" ;;
        codeberg)
            args=(--at gitea); repo="https://codeberg.org/$upstream" ;;
        *)
            log "  source '$source' is not handled by the daily check (the weekly updater still covers it)"
            return 0 ;;
    esac
    [ -n "$upstream" ] || { log "  no upstream_repo"; return 0; }

    [ "$fulltag" = true ] && args+=(--format tag)
    [ "$havingasset" = true ] && args+=(--having-asset)
    [ -n "$filter" ] && [ "$filter" != null ] && args+=(--only "$filter")
    [ -n "$exclude" ] && [ "$exclude" != null ] && args+=(--exclude "$exclude")
    [ "$beta" = true ] && args+=(--pre)

    lastversion "$repo" "${args[@]}" 2>/dev/null || { log "  lastversion found no release for $repo"; return 0; }
}

cmd_check() {
    local result='[]' addon updater current upstream version
    for addon in "$@"; do
        log "== $addon"
        if ! valid_addon "$addon"; then
            log "  ::warning::$addon is not an add-on folder with an updater.json, skipped"
            continue
        fi
        updater="$REPO_ROOT/$addon/updater.json"
        if [ "$(jq -r '.paused // false | tostring' "$updater")" = true ]; then
            log "  updates are paused in updater.json, skipped"
            continue
        fi
        current="$(jq -r '.upstream_version // ""' "$updater")"
        upstream="$(latest_upstream "$updater" | tail -n 1)"
        log "  current upstream: ${current:-?}, latest upstream: ${upstream:-?}"
        if [ -z "$current" ] || [ -z "$upstream" ] || [ "$current" = "$upstream" ]; then
            continue
        fi
        if ! version="$(python3 "$HA_VERSION" --current "$(config_version "$REPO_ROOT/$addon")" --upstream "$upstream")"; then
            log "  ::warning::no Home Assistant compliant version derived from $upstream, skipped"
            continue
        fi
        result="$(jq -c --arg a "$addon" --arg c "$current" --arg u "$upstream" --arg v "$version" \
            '. + [{addon: $a, current: $c, upstream: $u, version: $v}]' <<<"$result")"
    done
    echo "$result"
}

# Mirrors the file changes of addons_updater 99-run.sh, "Update if needed" block
cmd_apply() {
    local addon="$1" upstream="$2" folder current configversion version file updaterjson
    valid_addon "$addon" || { log "::error::invalid add-on $addon"; exit 1; }
    [ -n "$upstream" ] || { log "::error::empty upstream version"; exit 1; }
    folder="$REPO_ROOT/$addon"
    current="$(jq -r '.upstream_version // ""' "$folder/updater.json")"
    [ -n "$current" ] || { log "::error::$addon has no upstream_version"; exit 1; }
    configversion="$(config_version "$folder")"
    [ -n "$configversion" ] || { log "::error::$addon has no version in its config"; exit 1; }
    version="$(python3 "$HA_VERSION" --current "$configversion" --upstream "$upstream")"

    # Dockerfile / build files carry the upstream tag (e.g. ARG BUILD_UPSTREAM="x")
    for file in Dockerfile build.json build.yaml; do
        if [ -f "$folder/$file" ]; then
            sed -i "s/\"$(sed_pattern "$current")\"/\"$(sed_replacement "$upstream")\"/g" "$folder/$file"
        fi
    done

    if [ -f "$folder/config.json" ]; then
        jq --arg v "$version" '.version = $v' "$folder/config.json" > "$folder/config.json.tmp"
        mv "$folder/config.json.tmp" "$folder/config.json"
    else
        sed -i "/^version:/c\version: \"$version\"" "$folder/config.yaml"
    fi
    if [ "$(config_version "$folder")" != "$version" ]; then
        log "::error::version $version could not be written in $addon config"
        git -C "$REPO_ROOT" checkout -- "$addon"
        exit 1
    fi

    updaterjson="$(jq --arg version "$upstream" --arg date "$DATE" \
        '.upstream_version = $version | .last_update = $date' "$folder/updater.json")"
    printf '%s\n' "$updaterjson" > "$folder/updater.json"

    local upstream_repo source
    upstream_repo="$(jq -r '.upstream_repo' "$folder/updater.json")"
    source="$(jq -r '.source' "$folder/updater.json")"
    touch "$folder/CHANGELOG.md"
    if [ "$version" != "$upstream" ]; then
        sed -i "1i - Upstream tag : $upstream" "$folder/CHANGELOG.md"
    fi
    if [[ "$source" == *github* ]]; then
        sed -i "1i - Update to latest version from $upstream_repo (changelog : https://github.com/${upstream_repo%/}/releases)" "$folder/CHANGELOG.md"
    else
        sed -i "1i - Update to latest version from $upstream_repo" "$folder/CHANGELOG.md"
    fi
    sed -i "1i ## ${version} (${DATE})" "$folder/CHANGELOG.md"
    sed -i "1i\ " "$folder/CHANGELOG.md"

    echo "Updater bot : $addon updated to $version (upstream $upstream)"
}

# Same build context as onpr_check-pr.yaml and the same Dockerfile choice and build args as
# onpush_builder.yaml, on a scratch copy so the commit stays clean. Builds amd64, or the first
# listed architecture when the add-on has no amd64 build (that one needs QEMU).
cmd_build() {
    local addon="$1" file config build arch dockerfile
    valid_addon "$addon" || { log "::error::invalid add-on $addon"; exit 1; }
    work="$(mktemp -d)"
    trap 'rm -rf "$work"' EXIT
    # Working tree, so the uncommitted changes from apply are included
    git -C "$REPO_ROOT" ls-files -z | (cd "$REPO_ROOT" && xargs -0 cp --parents -P -t "$work")
    (cd "$work" && bash "$REPO_ROOT/.github/scripts/resolve_symlinks.sh")
    for file in ha_automodules.sh ha_autoapps.sh ha_entrypoint.sh bashio-standalone.sh ha_lsio.sh; do
        if [ -f "$work/.templates/$file" ]; then
            cp "$work/.templates/$file" "$work/$addon/$file"
        fi
    done

    config='{}'
    build='{}'
    for file in config.json config.yaml config.yml; do
        [ -f "$work/$addon/$file" ] && { config="$(yq -o=json '.' "$work/$addon/$file")"; break; }
    done
    for file in build.json build.yaml build.yml; do
        [ -f "$work/$addon/$file" ] && { build="$(yq -o=json '.' "$work/$addon/$file")"; break; }
    done
    arch="$(jq -rn --argjson c "$config" --argjson b "$build" \
        '((($b.build_from // {}) | keys) as $k | if ($k | length) > 0 then $k else ($c.arch // []) end)
         | if index("amd64") != null then "amd64" else (.[0] // "") end')"
    [ -n "$arch" ] || { log "::error::$addon lists no architecture"; exit 1; }
    dockerfile="$work/$addon/Dockerfile.$arch"
    [ -f "$dockerfile" ] || dockerfile="$work/$addon/Dockerfile"

    local -a args=(--platform "linux/$([ "$arch" = aarch64 ] && echo arm64 || echo "$arch")" --file "$dockerfile")
    local build_from
    build_from="$(jq -r --arg a "$arch" '.build_from[$a] // empty' <<<"$build")"
    args+=(--build-arg "BUILD_ARCH=$arch"
        --build-arg "BUILD_VERSION=$(jq -r '.version // "" | tostring' <<<"$config")"
        --build-arg "BUILD_DATE=$(date -u +%Y-%m-%dT%H:%M:%S+00:00)"
        --build-arg "BUILD_DESCRIPTION=$(jq -r '.description // ""' <<<"$config")"
        --build-arg "BUILD_NAME=$(jq -r '.name // ""' <<<"$config")"
        --build-arg "BUILD_REF=${GITHUB_SHA:-$(git -C "$REPO_ROOT" rev-parse HEAD)}"
        --build-arg "BUILD_REPOSITORY=${GITHUB_REPOSITORY:-alexbelgium/hassio-addons}")
    if [ -n "$build_from" ]; then
        args+=(--build-arg "BUILD_FROM=$build_from")
    fi
    log "Test build of $addon for $arch"
    docker buildx build "${args[@]}" "$work/$addon"
}

main() {
    local cmd="${1:-}"
    shift || true
    case "$cmd" in
        check) cmd_check "$@" ;;
        apply) [ $# -eq 2 ] || { log "usage: $0 apply ADDON UPSTREAM"; exit 2; }; cmd_apply "$@" ;;
        build) [ $# -eq 1 ] || { log "usage: $0 build ADDON"; exit 2; }; cmd_build "$@" ;;
        *) log "usage: $0 {check ADDON...|apply ADDON UPSTREAM|build ADDON}"; exit 2 ;;
    esac
}

main "$@"
