#!/usr/bin/env bash

set -euo pipefail

TARGET_BRANCH="main"

# Make sure we are in a git repo
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "❌ Not a git repository"
    exit 1
fi

# If this is a shallow clone, fetch enough history to compute merge bases
if git rev-parse --is-shallow-repository > /dev/null 2>&1 && git rev-parse --is-shallow-repository | grep -q true; then
    echo "🔄 Repository is shallow; fetching full history to enable merging…"
    git fetch --unshallow || git fetch --deepen=100000
fi

# PRs from other people's repositories: only this reviewed commit is merged, as their owners
# can push new ones at any time
REVIEWED='{
    "158": "f0fb6305ffc3e5fbdc1b3a8f9a3fb5b32132a623",
    "159": "ba94c497dcbd7f0b71ea3fe5df9224bd979bc69c"
}'

# Get list of open, non-draft PRs via GitHub API. Only branches of the repository itself, and the
# reviewed commits above: anyone can open a PR, and its code would run in the build and ship in
# the image without any review.
echo "🔍 Fetching open PRs..."
# A failed request stops the build: an empty list would ship an image without these PRs
pr_list=$(curl -fsS --retry 5 --retry-all-errors "https://api.github.com/repos/alexbelgium/BirdNET-Pi/pulls?state=open&per_page=100" \
    | jq -r --argjson reviewed "$REVIEWED" '.[] | select(.draft==false)
        | (if .head.repo.full_name=="alexbelgium/BirdNET-Pi" then .head.sha else $reviewed[.number | tostring] end) as $sha
        | select($sha) | "\(.number) \($sha)"')
mapfile -t PRS < <(printf '%s' "$pr_list")

if [[ ${#PRS[@]} -eq 0 ]]; then
    echo "✅ No open non-draft PRs found."
    exit 0
fi

echo "Found PRs: ${PRS[*]}"

# Update local repo
git fetch origin
git checkout "$TARGET_BRANCH"
git pull origin "$TARGET_BRANCH"

# Merge each PR
for entry in "${PRS[@]}"; do
    read -r pr sha <<< "$entry"
    echo "=== Merging PR #$pr ($sha) ==="

    # Fetch exactly the listed commit: the PR can change in the meantime
    git fetch origin "$sha"

    # Merge into target branch, no fast-forward (like GitHub)
    if ! git merge --no-ff -m "Merge PR #$pr" "$sha"; then
        echo "⚠️ Merge conflict in PR #$pr."
        echo "   Resolve manually, then run: git merge --continue"
        echo "   After resolving, re-run this script to finish remaining PRs."
        exit 1
    fi
done

echo "✅ All open non-draft PRs merged into $TARGET_BRANCH"
