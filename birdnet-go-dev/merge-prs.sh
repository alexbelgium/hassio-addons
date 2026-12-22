#!/usr/bin/env bash
#
# Build-time helper for the BirdNET-Go "from source" Home Assistant add-on.
#
# Clones the alexbelgium/birdnet-go fork, fast-forwards its main onto the
# tphakala/birdnet-go upstream (so main is fully synced with upstream), then
# merges every OPEN, NON-DRAFT ("in review") pull request on top - producing a
# source tree that is upstream main plus all work currently under review.
#
# The merged tree (including .git, which the BirdNET-Go build uses for version
# stamping) is written to the directory given as $1 so the Docker build can
# compile it.
#
# With --check the script does not build anything: it performs the exact same
# merge sequence, skips (instead of failing on) every conflicting PR, and prints
# one "!!! CONFLICT pr=#N conflicts-with=... files=... " line per offender before
# exiting 2. Use it to find conflicts *before* a build burns on them. This is a
# different question from GitHub's `mergeable` field, which compares a PR against
# its own base ref - for a stacked PR that base is another feature branch (often
# stale, sometimes belonging to a closed PR), so GitHub can report CLEAN for a PR
# that does not merge onto main at all.
#
# A clean textual merge is not a working build: two PRs can each add the same
# import, or a PR can call a function that upstream renamed, and git merges both
# without a conflict. So when nothing conflicts, --check then compiles the merged
# tree the way the build does - `task frontend-build` and a Go compile (no link) -
# and exits 3 if that fails. It needs task, go, gcc and npm on PATH and exits 4,
# without judging the tree, when one of them is missing.
#
# Environment:
#   BIRDNET_FORK       owner/repo of the fork           (default alexbelgium/birdnet-go)
#   BIRDNET_UPSTREAM   owner/repo of the upstream        (default tphakala/birdnet-go)
#   GH_TOKEN / GITHUB_TOKEN  optional, lifts the 60 req/h unauthenticated
#                            GitHub API rate limit; not required for public repos
#   PR_LIST_FILE       optional JSON of the fork's open PRs, as returned by
#                      GET /repos/<fork>/pulls?state=open; used instead of
#                      calling the API when the file exists and is not empty
#
set -euo pipefail

CHECK_ONLY="${MERGE_PRS_CHECK:-0}"
TARGET_DIR=""
while [ "$#" -gt 0 ]; do
    case "$1" in
        --check) CHECK_ONLY=1 ;;
        -*) echo "unknown option: $1" >&2; exit 64 ;;
        *)
            # Last-one-wins would silently clone into the wrong directory if a caller ever
            # appended an argument; the pre-flag script used "${1}", so refuse rather than
            # quietly change which operand counts.
            if [ -n "${TARGET_DIR}" ]; then
                echo "usage: merge-prs.sh [--check] <target-dir>" >&2
                exit 64
            fi
            TARGET_DIR="$1"
            ;;
    esac
    shift
done
: "${TARGET_DIR:?usage: merge-prs.sh [--check] <target-dir>}"

FORK="${BIRDNET_FORK:-alexbelgium/birdnet-go}"
UPSTREAM="${BIRDNET_UPSTREAM:-tphakala/birdnet-go}"

FORK_URL="https://github.com/${FORK}.git"
UPSTREAM_URL="https://github.com/${UPSTREAM}.git"
API_URL="https://api.github.com/repos/${FORK}/pulls?state=open&per_page=100"

# Optional token to lift the unauthenticated GitHub API rate limit.
GH_TOKEN="${GH_TOKEN:-${GITHUB_TOKEN:-}}"

log() { echo ">>> $*"; }

# Conflicting PRs collected in --check mode: "number|scope|files|title".
conflicting=()

LOCKFILE="frontend/package-lock.json"

# The single place that decides whether a conflicted merge is still acceptable.
# package-lock.json is generated content and stacked PRs can carry an older copy even when
# their source changes merge cleanly, so keep the lockfile already assembled on the base side
# — but only when it is the sole conflict. Any source conflict stays fatal.
# Returns 0 when it resolved and committed such a merge, 1 when the conflict is real.
# BOTH the real merge and the --check probe must go through here: when only the real merge
# applied the policy, the probe called a PR "conflicts-with=main" that the build would have
# merged fine, and printed the opposite remediation to the true one.
resolve_sole_lockfile() {
    local dir="$1"
    local -a conflicted
    mapfile -t conflicted < <(git -C "${dir}" diff --name-only --diff-filter=U)
    if [ "${#conflicted[@]}" -ne 1 ] || [ "${conflicted[0]}" != "${LOCKFILE}" ]; then
        return 1
    fi
    log "Resolving generated ${LOCKFILE} conflict using the base tree"
    git -C "${dir}" checkout --ours -- "${LOCKFILE}" || return 1
    git -C "${dir}" add "${LOCKFILE}" || return 1
    git -C "${dir}" commit --no-edit > /dev/null || return 1
}

# Does ${1} merge cleanly onto the pristine upstream-synced main? Probed in a
# throwaway worktree so the accumulated tree is left untouched. Tells apart a PR
# that is simply stale against main (fixable inside that PR's own branch) from
# one that only clashes with another open PR (needs a cross-PR decision).
merges_onto_main() {
    local sha="$1" tmpdir probe rc=0
    tmpdir="$(mktemp -d)"
    probe="${tmpdir}/probe"
    git worktree add --quiet --detach "${probe}" "${MAIN_SYNCED}"
    if ! git -C "${probe}" merge --no-edit --no-ff -m probe "${sha}" > /dev/null 2>&1; then
        # Same policy as the real merge, or this misclassifies a lockfile-only clash.
        resolve_sole_lockfile "${probe}" > /dev/null 2>&1 || rc=1
    fi
    git worktree remove --force "${probe}" > /dev/null 2>&1 || true
    # worktree remove only takes the child back; without this the mktemp parent is left behind
    # on every checked conflict.
    rmdir "${tmpdir}" > /dev/null 2>&1 || true
    return "${rc}"
}

# Does the merged tree in the current directory compile? Runs the same
# `task frontend-build` as the add-on build, then compiles the Go code. `go list -export`
# type-checks and compiles every package without linking, so it needs the TensorFlow Lite
# headers (fetched by the tree's own Taskfile) but not the C library. noembed matches the
# build and leaves out the model files; the amd64 openvino tag is not covered.
verify_compiles() {
    log "Building the frontend of the merged tree"
    task frontend-build || return 1
    log "Compiling the Go code of the merged tree"
    task --silent check-tensorflow > /dev/null || return 1
    CGO_ENABLED=1 CGO_CFLAGS="-I${PWD}/.cache/tensorflow" \
        go list -export -tags noembed -f '' ./... > /dev/null || return 1
}

git config --global user.email "addon-builder@users.noreply.github.com"
git config --global user.name "BirdNET-Go Addon Builder"
git config --global advice.detachedHead false

log "Cloning fork ${FORK}"
git clone "${FORK_URL}" "${TARGET_DIR}"
cd "${TARGET_DIR}"
git checkout main

log "Syncing main with upstream ${UPSTREAM}"
git remote add upstream "${UPSTREAM_URL}"
git fetch --no-tags upstream main
# --no-ff keeps an explicit sync commit; a no-op when main is already current.
git merge --no-edit --no-ff upstream/main
MAIN_SYNCED="$(git rev-parse HEAD)"

log "Querying open non-draft PRs from ${FORK}"
auth_header=()
if [ -n "${GH_TOKEN}" ]; then
    auth_header=(-H "Authorization: Bearer ${GH_TOKEN}")
fi

# Unauthenticated calls share GitHub's 60 req/h per-IP budget with every other
# job on the runner, so a 403/429 (rate limit) or 5xx is retried. The wait
# follows Retry-After or X-RateLimit-Reset when GitHub sends them, in full;
# one 15-minute budget bounds the whole call, and a wait that does not fit in
# it fails at once instead of sending a request GitHub would refuse.
fetch_pr_json() {
    local attempt=1 max_attempts=6 deadline=$((SECONDS + 900)) secondary=0
    local hdr body status rc wait timed reset remaining retry_after now left
    hdr="$(mktemp)" || return 1
    body="$(mktemp)" || {
        rm -f "${hdr}"
        return 1
    }
    while :; do
        # A stalled request is cut off at the time left (at most 60s), and
        # none starts once the budget is spent.
        left=$((deadline - SECONDS))
        if [ "${left}" -le 0 ]; then
            echo "GitHub API: retry budget spent after $((attempt - 1)) attempt(s)" >&2
            rm -f "${hdr}" "${body}"
            return 1
        fi
        [ "${left}" -gt 60 ] && left=60
        # curl prints 000 itself when no response arrived. Its exit code is
        # kept apart so a known status (e.g. 404) survives a cut-off body.
        rc=0
        status="$(curl -sSL "${auth_header[@]}" \
            --connect-timeout 15 --max-time "${left}" \
            -H "Accept: application/vnd.github+json" \
            -H "X-GitHub-Api-Version: 2022-11-28" \
            -D "${hdr}" -o "${body}" -w '%{http_code}' \
            "${API_URL}")" || rc=$?
        [ -n "${status}" ] || status=000
        # A transfer that broke after a redirect reports the 3xx. Retry it
        # only for transient curl errors (connect, timeout, reset, partial),
        # not e.g. 47 (redirect loop), which would fail the same way again.
        if [[ "${status}" == 3?? ]]; then
            case "${rc}" in
                7 | 18 | 28 | 35 | 52 | 55 | 56) status=000 ;;
            esac
        fi
        # A 200 whose transfer did not complete is retried, never parsed.
        if [ "${status}" = "200" ] && [ "${rc}" -eq 0 ]; then
            if ! cat "${body}"; then
                rm -f "${hdr}" "${body}"
                return 1
            fi
            rm -f "${hdr}" "${body}"
            return 0
        fi
        # A 403 for a token that needs SSO authorization is not a rate limit:
        # waiting cannot fix it.
        if [ "${status}" = "403" ] && grep -qi '^x-github-sso:' "${hdr}"; then
            echo "GitHub API returned HTTP 403: the token needs SSO authorization for ${FORK}" >&2
            rm -f "${hdr}" "${body}"
            return 1
        fi
        case "${status}" in
            200 | 403 | 429 | 5?? | 000) ;;
            *)
                echo "GitHub API returned HTTP ${status}:" >&2
                head -c 500 "${body}" >&2 || true
                rm -f "${hdr}" "${body}"
                return 1
                ;;
        esac
        retry_after="$(tr -d '\r' <"${hdr}" | awk -F': *' 'tolower($1)=="retry-after"{print $2}' | tail -n1)"
        remaining="$(tr -d '\r' <"${hdr}" | awk -F': *' 'tolower($1)=="x-ratelimit-remaining"{print $2}' | tail -n1)"
        reset="$(tr -d '\r' <"${hdr}" | awk -F': *' 'tolower($1)=="x-ratelimit-reset"{print $2}' | tail -n1)"
        now="$(date +%s)"
        # Honor the later of Retry-After and the primary-limit reset when
        # GitHub sends both. Retry-After is decimal per RFC 9110 ("08" is 8);
        # leading zeros are dropped, and a value too long to fit the budget
        # becomes the budget itself so the deadline check below gives up.
        wait=0
        timed=0
        if [[ "${retry_after}" =~ ^[0-9]+$ ]]; then
            timed=1
            retry_after="${retry_after#"${retry_after%%[!0]*}"}"
            if [ "${#retry_after}" -gt 6 ]; then
                wait=900
            else
                wait=$((10#${retry_after:-0}))
            fi
        fi
        if [ "${remaining}" = "0" ] && [[ "${reset}" =~ ^[0-9]{1,12}$ ]]; then
            # A primary limit, even one whose reset has just passed: its
            # delay is never replaced by the secondary-limit fallback.
            timed=1
            reset=$((10#${reset}))
            [ $((reset - now + 5)) -gt "${wait}" ] && wait=$((reset - now + 5))
        fi
        if [ "${timed}" -eq 0 ]; then
            if [ "${status}" = "403" ] || [ "${status}" = "429" ]; then
                # Secondary rate limit without timing headers: GitHub asks for
                # at least a minute, doubling on each repeated secondary limit.
                wait=$((60 << secondary))
                secondary=$((secondary + 1))
            else
                wait=$((15 * attempt))
            fi
        fi
        [ "${wait}" -lt 1 ] && wait=1
        # Give up rather than sleep into the deadline: no request ever starts
        # once the budget is spent.
        if [ "${attempt}" -ge "${max_attempts}" ] || [ $((SECONDS + wait)) -ge "${deadline}" ]; then
            echo "GitHub API still returned HTTP ${status} (curl exit ${rc}) after ${attempt} attempt(s):" >&2
            head -c 500 "${body}" >&2 || true
            rm -f "${hdr}" "${body}"
            return 1
        fi
        log "GitHub API returned HTTP ${status} (rate limit remaining: ${remaining:-?}); retry ${attempt}/$((max_attempts - 1)) in ${wait}s" >&2
        sleep "${wait}"
        attempt=$((attempt + 1))
    done
}

if [ -n "${PR_LIST_FILE:-}" ] && [ -s "${PR_LIST_FILE}" ]; then
    log "Using the PR list from ${PR_LIST_FILE}"
    pr_json="$(cat "${PR_LIST_FILE}")"
else
    pr_json="$(fetch_pr_json)"
fi

# Open, non-draft PRs only ("in review"), oldest first for a stable merge order.
# Only branches of the fork itself: anyone can open a PR from their own copy, and
# its code would run in the build and ship in the image without any review.
mapfile -t prs < <(echo "${pr_json}" \
    | jq -r --arg fork "${FORK}" 'sort_by(.number) | .[]
        | select(.draft == false and .head.repo.full_name == $fork)
        | "\(.number)\t\(.head.sha)\t\(.title)"')

if [ "${#prs[@]}" -eq 0 ]; then
    log "No open non-draft PRs to merge - building upstream-synced main only"
else
    log "Merging ${#prs[@]} open non-draft PR(s)"
fi

for entry in "${prs[@]}"; do
    number="$(printf '%s' "${entry}" | cut -f1)"
    sha="$(printf '%s' "${entry}" | cut -f2)"
    title="$(printf '%s' "${entry}" | cut -f3-)"
    log "Merging PR #${number}: ${title} (${sha})"
    # Fetch the PR head commit by number; works unauthenticated for public repos.
    git fetch --no-tags origin "refs/pull/${number}/head"
    if ! git merge --no-edit --no-ff -m "Merge PR #${number}: ${title}" "${sha}"; then
        mapfile -t conflicted_files < <(git diff --name-only --diff-filter=U)

        if resolve_sole_lockfile .; then
            : # generated lockfile only - the merge is committed and the build continues
        else
            echo "!!! Merge conflict while merging PR #${number} (${title})." >&2
            if [ "${#conflicted_files[@]}" -gt 0 ]; then
                printf '!!! Conflicting file: %s\n' "${conflicted_files[@]}" >&2
            fi
            git merge --abort || true

            if [ "${CHECK_ONLY}" = "1" ]; then
                scope="accumulated"
                merges_onto_main "${sha}" || scope="main"
                conflicting+=("${number}|${scope}|${conflicted_files[*]:-}|${title}")
                log "check mode: skipping PR #${number}, continuing with the rest"
                continue
            fi

            echo "!!! Resolve the conflict in the fork or pause this PR, then rebuild." >&2
            exit 1
        fi
    fi
done

if [ "${CHECK_ONLY}" = "1" ]; then
    if [ "${#conflicting[@]}" -eq 0 ]; then
        log "Every open non-draft PR merges into the combined build tree"
        for tool in task go gcc npm; do
            if ! command -v "${tool}" > /dev/null 2>&1; then
                echo "!!! BUILD CHECK cannot run: ${tool} is not on PATH, so the merged tree was not compiled." >&2
                exit 4
            fi
        done
        if ! verify_compiles; then
            echo "!!! BUILD CHECK FAILED: the merged tree does not compile, so the add-on build would fail." >&2
            echo "!!! The errors above name the files; fix the PR that owns them, then re-run --check." >&2
            exit 3
        fi
        log "CHECK OK: every open non-draft PR merges and the combined tree compiles"
        exit 0
    fi
    echo "!!! CHECK FAILED: ${#conflicting[@]} PR(s) would break the add-on build" >&2
    for entry in "${conflicting[@]}"; do
        IFS='|' read -r number scope files title <<<"${entry}"
        echo "!!! CONFLICT pr=#${number} conflicts-with=${scope} files=${files} title=${title}" >&2
    done
    echo "!!! conflicts-with=main     -> the PR is stale against main; merge main into its branch and resolve there." >&2
    echo "!!! conflicts-with=accumulated -> the PR only clashes with another open PR; decide which one owns the hunk." >&2
    exit 2
fi

log "Merged HEAD: $(git rev-parse --short HEAD)"
log "Source tree ready at ${TARGET_DIR}"
