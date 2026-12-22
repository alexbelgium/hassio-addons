#!/usr/bin/env bash
# Checks, bot reviews and review threads of a PR.
#
#   pr_review.sh status  <PR>                      checks, bot reviews on the head commit, threads
#   pr_review.sh list    <PR>                      full text of the review comments and bodies
#   pr_review.sh reply   <PR> <COMMENT_ID> <text|@file>
#   pr_review.sh resolve <PR> <COMMENT_ID...>      ids from status; any comment of the thread works
#   pr_review.sh watch   <PR> [minutes]            poll the checks (default 180; run backgrounded)
#
# watch exits 0 when every blocking check passed or was skipped, 1 on a failure, 2 when it ran out
# of minutes or could not read the checks. It judges checks only: read the "bot reviews" lines too,
# because a rate-limited or skipped CodeRabbit run does not fail any check.
set -uo pipefail
# shellcheck source=/dev/null
. "$(dirname "${BASH_SOURCE[0]}")/gh_rest.sh"

usage() { sed -n '2,13p' "$0" | sed 's/^# \?//'; exit 2; }
CMD="${1:-}"; PR="${2:-}"
[[ "$PR" =~ ^[0-9]+$ ]] || usage
API="repos/$REPO"
# Red on many add-on PRs and gates nothing (master has no branch protection): shown, not counted.
ADVISORY='^Codacy Static Code Analysis$'

head_sha() { gh api "$API/pulls/$PR" --jq .head.sha; }

# name <TAB> pass|skip|pending|fail, latest run per name. Unknown states count as fail.
checks() {
    local runs statuses
    runs=$(rest_pages "$API/commits/$1/check-runs" .check_runs) || return 1
    statuses=$(rest_pages "$API/commits/$1/statuses" .) || return 1
    {
        jq -r '[.name, (if .status != "completed" then "pending"
            elif .conclusion == "success" then "pass"
            elif (.conclusion == "skipped" or .conclusion == "neutral") then "skip"
            else "fail" end), (.started_at // "9999")] | @tsv' <<< "$runs"
        jq -r '[.context, ({success: "pass", pending: "pending"}[.state] // "fail"), .created_at] | @tsv' <<< "$statuses"
    } | sort -t$'\t' -k1,1 -k3,3r | awk -F'\t' 'NF && !seen[$1]++ { print $1 "\t" $2 }'
}

# What each review bot did with this commit. "Not reviewed" is easy to miss: CodeRabbit reports a
# rate limit as a neutral check, and neither bot reviews drafts.
bot_reviews() {
    local runs comments cr cx
    if ! runs=$(rest_pages "$API/commits/$1/check-runs?check_name=CodeRabbit" .check_runs) ||
        ! comments=$(rest_pages "$API/issues/$PR/comments" .); then
        echo "  UNKNOWN: could not read them"; return 1
    fi
    cr=$(jq -rs 'sort_by(.started_at) | last // empty | if .status != "completed" then "running"
            elif .conclusion == "success" then "reviewed" else "NOT reviewed: \(.output.title // .conclusion)" end' <<< "$runs")
    echo "  CodeRabbit: ${cr:-NOT reviewed: no run on this commit}"
    cx=$(jq -r 'select(.user.login == "chatgpt-codex-connector[bot]") | .body' <<< "$comments" |
        sed -n 's/.*codex-review-state:v1 \({.*}\) *-->.*/\1/p' | tail -1 |
        jq -r --arg sha "$1" '.code_review | if .commit_sha == $sha then "\(.status)" else "NOT reviewed: last review was on \(.commit_sha // "none" | .[0:9])" end')
    echo "  Codex: ${cx:-NOT reviewed: no summary comment}"
}

# resolved|OPEN <TAB> comment ids (comma-separated) <TAB> path:line <TAB> GraphQL thread id or "-".
# Cloud sessions have a REST route for threads; elsewhere only GraphQL lists and resolves them.
threads() {
    local out
    if out=$(gh api "$API/pulls/$PR/ccr/review_threads" 2> /dev/null); then
        jq -r '.[] | [(if .resolved then "resolved" else "OPEN" end), (.comment_ids | map(tostring) | join(",")),
            "\(.path):\(.line // "-")", "-"] | @tsv' <<< "$out"
        return
    fi
    # shellcheck disable=SC2016 # GraphQL variables, not shell ones
    gh api graphql --paginate -F n="$PR" -f o="${REPO%%/*}" -f r="${REPO##*/}" -f query='
        query($o: String!, $r: String!, $n: Int!, $endCursor: String) {
          repository(owner: $o, name: $r) { pullRequest(number: $n) {
            reviewThreads(first: 100, after: $endCursor) { pageInfo { hasNextPage endCursor }
              nodes { id isResolved path line comments(first: 100) { nodes { databaseId } } } } } } }' \
        --jq '.data.repository.pullRequest.reviewThreads.nodes[] | [(if .isResolved then "resolved" else "OPEN" end),
            ([.comments.nodes[].databaseId | tostring] | join(",")), "\(.path):\(.line // "-")", .id] | @tsv'
}

case "$CMD" in
status)
    sha=$(head_sha) || exit 2
    meta=$(gh api "$API/pulls/$PR" --jq '"\(.state), draft=\(.draft), merge state \(.mergeable_state)"') || exit 2
    echo "== checks on ${sha:0:9} ($meta) =="
    out=$(checks "$sha") || { echo "could not read the checks" >&2; exit 2; }
    awk -F'\t' '{ printf "  %-8s %s\n", $2, $1 }' <<< "$out"
    echo "== bot reviews on this commit =="
    bot_reviews "$sha"
    echo "== review threads (state, comment ids, place) =="
    out=$(threads) || { echo "could not list the review threads" >&2; exit 2; }
    cut -f1-3 <<< "$out" | sed 's/^/  /'
    ;;
list)
    c=$(rest_pages "$API/pulls/$PR/comments" .) || { echo "could not read the comments" >&2; exit 2; }
    r=$(rest_pages "$API/pulls/$PR/reviews" .) || { echo "could not read the reviews" >&2; exit 2; }
    echo "== inline comments =="
    jq -r '"=== [\(.id)] \(.user.login) | \(.path):\(.line // .original_line) ===\n\(.body)\n"' <<< "$c"
    echo "== review bodies =="
    jq -r 'select(.body != "") | "--- \(.user.login) (\(.state)) on \(.commit_id[0:9]) ---\n\(.body)\n"' <<< "$r"
    ;;
reply)
    ID="${3:?comment id}"; BODY="${4:?text or @file}"
    # -F reads a file for a value starting with @; -f sends the text as it is
    flag=-f; [ "${BODY#@}" != "$BODY" ] && flag=-F
    if out=$(gh api "$API/pulls/$PR/comments/$ID/replies" "$flag" body="$BODY" --jq .id 2>&1) && [ -n "$out" ]; then
        echo "replied to $ID (comment $out)"
    else
        echo "FAILED to reply to $ID: $out" >&2
        echo "  (a review body or a PR conversation comment has no thread: answer those with a PR comment)" >&2
        exit 1
    fi
    ;;
resolve)
    shift 2; [ $# -gt 0 ] || usage
    all=$(threads) || { echo "could not list the review threads" >&2; exit 2; }
    rc=0
    for id in "$@"; do
        line=$(awk -F'\t' -v id="$id" '$4 == id || index("," $2 ",", "," id ",")' <<< "$all")
        IFS=$'\t' read -r _ ids _ node <<< "$line"
        if [ -z "$line" ]; then
            done="no such thread"
        elif [ "$node" = - ]; then
            done=FAILED
            gh api -X POST "$API/pulls/$PR/ccr/comments/${ids%%,*}/resolve" > /dev/null && done=true
        else
            done=$(gh api graphql -f query="mutation{resolveReviewThread(input:{threadId:\"$node\"}){thread{isResolved}}}" \
                --jq .data.resolveReviewThread.thread.isResolved)
        fi
        if [ "$done" = true ]; then echo "  $id: resolved"; else echo "  $id: ${done:-FAILED}"; rc=1; fi
    done
    exit "$rc"
    ;;
watch)
    MINS="${3:-180}"
    sha=$(head_sha) || exit 2
    end=$((SECONDS + MINS * 60)); rc=2; prev=""
    while :; do
        if out=$(checks "$sha") && blocking=$(grep -Ev "${ADVISORY%\$}"$'\t' <<< "$out") && [ -n "$blocking" ]; then
            [ "$out" != "$prev" ] && { awk -F'\t' '{ printf "%s=%s  ", $1, $2 } END { print "" }' <<< "$out"; prev="$out"; }
            if grep -q $'\tfail$' <<< "$blocking"; then rc=1; break; fi
            # The three gates appear (or appear as skipped) only after check-addon-changes, so a list
            # without them is not complete yet
            if ! grep -q $'\tpending$' <<< "$blocking" && grep -q '^Check if CHANGELOG' <<< "$blocking" &&
                grep -q '^Addon linting' <<< "$blocking" && grep -q '^Test addon build' <<< "$blocking"; then rc=0; break; fi
        fi
        [ "$SECONDS" -ge "$end" ] && break
        sleep 60
    done
    [ $rc -ne 0 ] || [ "$(head_sha)" = "$sha" ] || { echo "the PR head moved or could not be read: run this again"; rc=2; }
    case $rc in
    0) echo "CHECKS: passed on ${sha:0:9}" ;;
    1) echo "CHECKS: FAILED on ${sha:0:9}: $(grep $'\tfail$' <<< "$blocking" | cut -f1 | paste -sd, -)" ;;
    2) echo "CHECKS: no verdict on ${sha:0:9}. This is not a pass" ;;
    esac
    grep -q '^Test addon build'$'\t''skip$' <<< "${out:-}" && echo "  no add-on config.* changed: CHANGELOG, linter and build were skipped, not passed"
    echo "bot reviews:"; bot_reviews "$sha"
    exit "$rc"
    ;;
*) usage ;;
esac
