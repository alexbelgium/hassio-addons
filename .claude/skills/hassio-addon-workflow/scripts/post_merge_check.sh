#!/usr/bin/env bash
# After a PR merges: wait for the Builder run of its merge commit, then confirm that the PR's files
# on master still match that commit (the builder reverts a push whose build fails, sometimes for
# reasons unrelated to the diff).
#
#   post_merge_check.sh <PR> [minutes]     default 60; run it backgrounded
#
# Exit 0: built (or no build needed) and the change is on master.
# Exit 1: the build failed or master no longer matches. On a failed build it prints the
#         "[<addon>] Image build failed" issues, which hold the error excerpt and revert result.
# Exit 2: nothing was established (not merged, API or fetch error, no run, or out of minutes).
set -uo pipefail
# shellcheck source=/dev/null
. "$(dirname "${BASH_SOURCE[0]}")/gh_rest.sh"
cd "$(git rev-parse --show-toplevel)" || exit 2
PR="${1:-}"; MINUTES="${2:-60}"
[[ "$PR" =~ ^[0-9]+$ ]] || { sed -n '2,13p' "$0" | sed 's/^# \?//'; exit 2; }

info=$(gh api "repos/$REPO/pulls/$PR" --jq '"\(.merged) \(.merge_commit_sha)"') || { echo "could not read #$PR"; exit 2; }
read -r MERGED SHA <<< "$info"
[ "$MERGED" = true ] || { echo "#$PR is not merged"; exit 2; }
files=$(rest_pages "repos/$REPO/pulls/$PR/files" .) || { echo "could not list #$PR's files"; exit 2; }
# A rename also has to stay gone from its old path
mapfile -t FILES < <(jq -r '.filename, (.previous_filename // empty)' <<< "$files" | sort -u)
[ "${#FILES[@]}" -gt 0 ] || { echo "#$PR has no files"; exit 2; }
echo "#$PR merged as ${SHA:0:9}; ${#FILES[@]} path(s)"

built=1
if grep -qE '^[^/]+/config\.(json|ya?ml)$' <<< "$(printf '%s\n' "${FILES[@]}")"; then
    deadline=$((SECONDS + MINUTES * 60)); run=""; status=""; conclusion=""
    while :; do
        r=$(gh api "repos/$REPO/actions/runs?head_sha=$SHA&event=push" \
            --jq '[.workflow_runs[] | select(.name == "Builder")][0] // empty | "\(.id) \(.status) \(.conclusion)"') &&
            read -r run status conclusion <<< "$r"
        [ "$status" = completed ] && break
        if [ -z "$run" ] && [ "$SECONDS" -gt 600 ]; then echo "BUILD: no Builder run for ${SHA:0:9}"; exit 2; fi
        [ "$SECONDS" -ge "$deadline" ] && { echo "BUILD: run ${run:-none} not finished after $MINUTES min"; exit 2; }
        sleep 60
    done
    url="https://github.com/$REPO/actions/runs/$run"
    case "$conclusion" in
    success) echo "BUILD: the Builder run succeeded $url" ;;
    skipped) echo "BUILD: skipped ([nobuild]) $url" ;;
    *)
        echo "BUILD: FAILED ($conclusion) $url"; built=0
        gh api -X GET search/issues -f q="repo:$REPO is:issue \"Image build failed\" $SHA" \
            --jq '.items[] | "  read: \(.title) \(.html_url)"'
        ;;
    esac
else
    echo "BUILD: not triggered (no top-level config.* changed)"
fi

# Fetch after the build: a revert lands at the end of the failing run
git fetch -q origin master "$SHA" || { echo "MASTER: could not fetch it"; exit 2; }
if git diff --quiet "$SHA" origin/master -- "${FILES[@]}"; then
    echo "MASTER: matches the merge commit"
else
    git log --format='MASTER: REVERTED by %h %s' --grep="This reverts commit $SHA" "$SHA"..origin/master
    echo "MASTER: differs from the merge commit. Latest commits on those paths:"
    git log --oneline "$SHA"..origin/master -- "${FILES[@]}" | head -10
    exit 1
fi
[ "$built" = 1 ]
