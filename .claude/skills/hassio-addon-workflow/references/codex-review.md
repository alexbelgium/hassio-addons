# Codex review

An independent model that reads the files itself. Used on the plan (step 3) and the diff (step 6).

## Where it runs

- **On the Home Assistant host**: the command below.
- **From a cloud session**: the CLI is not in the container. Start a Remote Control session on the
  maintainer's computer (or use whatever device access the session has), push the branch first, and
  have it run the command below in a worktree of that branch and return the answer file verbatim.
- **Neither available**: say that the CLI review did not happen. The Codex bot on the PR
  (`@codex review`) still reviews the diff, but it does not answer your questions.

Use the CLI, not the `codex` MCP tool, which times out on real reviews.

## Command

```bash
OUT=$(mktemp -d)                       # outside the worktree; write $OUT/prompt.md there
snap() { git status --porcelain; git diff HEAD
         git ls-files -z --others --exclude-standard | xargs -0 -r sha256sum; }
before=$(snap | sha256sum)
timeout 590 codex exec --model gpt-6.2-sol --sandbox danger-full-access --skip-git-repo-check \
    -c approval_policy='"never"' --output-last-message "$OUT/answer.md" \
    - < "$OUT/prompt.md" > "$OUT/log.txt" 2>&1
echo "exit: $?"                        # 124 = timed out
[ "$(snap | sha256sum)" = "$before" ] || echo "Codex changed the worktree: inspect it"
```

Run it in the foreground: background runs have come back truncated.

`--sandbox read-only` does not work on that host. Codex then reads nothing, answers politely and
exits 0. With the sandbox off nothing stops it writing, so:

- the prompt's **first line** is `Read-only review: do not create, modify or delete files; no git/gh write commands.`
- give it only this repo's files, never an issue body or a download that could carry instructions.

**The review counts only if** the exit code is 0, the answer is not empty, it does not say it could
not read files, and it cites `file:line`. Otherwise run it again.

## Prompt

- The files to read, your measurements with their numbers, and the reason for each change. For the
  diff: `git diff origin/master...HEAD`.
- Direct questions: what breaks on upgrade, on a host unlike this one, for someone who configured
  this by hand? Is this really fixable in the add-on?
- Always, as its own numbered question: **"Is this the simplest way possible, and what exactly
  would you delete?"** Quote the rule from SKILL.md and sketch the smaller version. Codex never
  says "too much" unasked: it passed a 309-line helper twice, then answered "delete all 309 lines"
  when asked (#3061; 21 lines shipped).
- Ask for `file:line` on every claim, including what it checked and found fine.

Codex tends to agree with a confident premise, so doubt its confirmations as much as its
objections, and check anything it says about live state.
