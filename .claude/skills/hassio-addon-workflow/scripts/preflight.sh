#!/usr/bin/env bash
# Say where this session runs, what works here, and whether the checkout matches what is running.
#
# Usage: preflight.sh [addon-slug]
# Exit 2: the running add-on was not built from this checkout's version of it.
set -uo pipefail
cd "$(git rev-parse --show-toplevel 2> /dev/null)" 2> /dev/null || { echo "run this inside the repo" >&2; exit 1; }
SLUG="${1:-}"
has() { command -v "$1" > /dev/null 2>&1; }

echo "== here =="
if [ -n "${BUILD_VERSION:-}" ]; then
    echo "  inside a running add-on (BUILD_VERSION=$BUILD_VERSION): measure.sh and env_trace.sh work on it"
else
    echo "  not inside an add-on: nothing here can be measured live"
fi
if docker info > /dev/null 2>&1; then echo "  Docker: running. Test images with run_image.sh"
elif has dockerd; then echo "  Docker: installed, not started. run_image.sh prints the start command"
else echo "  Docker: none. Use image_rootfs.sh; CI is the only build test"; fi
if has codex; then echo "  Codex CLI: yes"; else echo "  Codex CLI: no. It runs on the maintainer's computer: references/codex-review.md"; fi
if gh api graphql -f query='{viewer{login}}' > /dev/null 2>&1; then echo "  GitHub: REST and GraphQL"
elif gh api rate_limit > /dev/null 2>&1; then echo "  GitHub: REST only. gh pr, gh issue and gh repo fail; use gh api and pr_review.sh"
else echo "  GitHub: no access"; fi
for t in shellcheck hadolint yamllint; do has "$t" || has uvx || echo "  $t: missing, and no uv to fetch it: validate.sh will say INCOMPLETE"; done

echo "== repo =="
git fetch -q origin master || echo "  WARNING: could not fetch origin/master; what follows may be stale"
echo "  $(pwd) on $(git branch --show-current | grep . || echo "a detached HEAD"), $(git rev-list --count HEAD..origin/master) commit(s) behind origin/master, $(git status --porcelain | grep -c .) uncommitted file(s)"
if [ "$(git worktree list | grep -c .)" -gt 1 ]; then
    echo "  shared by $(git worktree list | grep -c .) worktrees: never git stash (refs/stash is shared), and work in your own:"
    echo "    git worktree add -b <branch> <dir> origin/master"
fi

[ -n "${BUILD_VERSION:-}" ] || exit 0
# The hostname is <8 hex>-<slug with dashes>; a slug can itself contain dashes
if [ -z "$SLUG" ]; then
    b="${HOSTNAME:-}"; [[ "$b" =~ ^[0-9a-f]{8}-(.+)$ ]] && b="${BASH_REMATCH[1]}"
    for c in "${b//-/_}" "$b"; do [ -f "$c/config.yaml" ] && { SLUG="$c"; break; }; done
fi
[ -f "$SLUG/config.yaml" ] || { echo "  cannot tell which add-on this is: preflight.sh <addon-slug>"; exit 1; }
v() { sed -n 's/[[:space:]]\+#.*//; s/^version:[[:space:]]*//p' | head -1 | tr -d "\"'"; }
here=$(v < "$SLUG/config.yaml")
if [ "$here" = "$BUILD_VERSION" ]; then
    echo "  $SLUG: checkout and running image are both $here (same version, not proof of the same source)"
else
    echo "  $SLUG: MISMATCH. Running $BUILD_VERSION, checkout $here, origin/master $(git show "origin/master:$SLUG/config.yaml" | v)"
    exit 2
fi
