#!/usr/bin/env bash
# Sourced by pr_review.sh and post_merge_check.sh. REST only: cloud sessions are refused GraphQL,
# and `gh repo view`, `gh pr ...` and `gh issue ...` all use it. REST works everywhere.

REPO="${HASSIO_REPO:-}"
if [ -z "$REPO" ]; then
    REPO=$(git remote get-url origin 2> /dev/null | sed -E 's#\.git$##; s#^.*[/:]([^/:]+/[^/]+)$#\1#')
fi
[[ "$REPO" =~ ^[^/]+/[^/]+$ ]] || { echo "cannot determine repo; set HASSIO_REPO=owner/name" >&2; exit 2; }

# rest_pages <path> <jq filter giving an array>: every element, one JSON per line. Pages by number,
# because `gh api --paginate` can stop after the first page behind the cloud proxy. Fails if any
# page fails, so a partial list is never mistaken for a complete one.
rest_pages() {
    local path="$1" filter="$2" sep='?' page=1 out
    [[ "$path" == *\?* ]] && sep='&'
    while :; do
        out=$(gh api "$path${sep}per_page=100&page=$page" --jq "$filter | .[] | tojson") || return 1
        [ -n "$out" ] && printf '%s\n' "$out"
        [ "$(grep -c . <<< "$out")" -lt 100 ] && return 0
        page=$((page + 1))
    done
}
