---
name: hassio-addon-workflow
description: >-
  Workflow for alexbelgium/hassio-addons Home Assistant add-on work: reproduce on the real image,
  choose the smallest mechanism, independent Codex review, implement, open a PR, resolve
  CodeRabbit / Codex bot review comments, check the build after the merge. Use for any task
  touching an add-on in this repo (bugs, RAM/CPU tuning, ingress, data migration, Dockerfile,
  config.yaml, build.json, updater.json, cont-init.d, services.d or s6 changes, version and
  CHANGELOG bumps, a failing add-on CI check, opening or iterating PRs) and, on an add-on task,
  when asked to "check with codex", "verify with chatgpt", or resolve bot comments. Cheap for
  small asks: a light path skips the heavy steps.
---

# Home Assistant add-on workflow

`CLAUDE.md` owns the repo's structure, version format and automation; it is not repeated here. The
person's instructions, and the maintainer routine's prompt when it runs this skill, win over this
file.

```bash
SKILL="$(git rev-parse --show-toplevel)/.claude/skills/hassio-addon-workflow"
bash "$SKILL/scripts/preflight.sh"     # where am I, what works here, is the checkout current
```

Sessions run in two places, and preflight tells which:

| | Cloud container | Maintainer's Home Assistant host |
| --- | --- | --- |
| Test the image | `run_image.sh` (Docker works) | `measure.sh`, `env_trace.sh` on installed add-ons; `image_rootfs.sh` for the rest (no Docker) |
| GitHub | REST only: `gh api`, never `gh pr` | everything |
| Codex CLI | on the maintainer's computer | here |
| Checkout | your own | shared: work in a worktree, never `git stash` |
| Shell output | complete | `rtk` can hide lines: for output you will parse, use a file or `rtk proxy <cmd>` |

**One rule above the others: ship the smallest thing that works, built from what the repo already
has.** One person maintains 120+ add-ons, so the same problem should be solved the same way
everywhere. Add complexity only for a case you can name: the input, image or host where it happens,
measured or documented. Otherwise leave the branch out and let the case fail visibly.

**Light path**: typos, docs, CHANGELOG, version bumps, and one-file fixes at levels 1-3 of the
ladder below. Steps 1, 4, 5, 7-10. **Full loop**: everything else, meaning new files or mechanisms,
changed defaults, performance, stored user data, several add-ons, or an explicit request for Codex.
All steps. Move to the full loop as soon as a light task outgrows its description.

## 1. Scope

Write down the goal and what "done" means. "Why is it slow?" asks for a diagnosis, not a fix.
Changing a default that users already run with is the maintainer's decision: ask first. For an
issue, read the whole thread and `git log origin/master -- <addon>`: it may already be fixed.

## 2. Evidence

Reproduce on the image that ships. Reading source gives a hypothesis, not a cause (#3204 was
misdiagnosed that way, then solved in minutes on the real image).

- Bug, ingress, startup, upgrade: `run_image.sh <addon>` runs the published image with your changes
  on top, next to a fake Supervisor. Run it on master first to see the bug.
- "I set an option and nothing happened": `env_trace.sh <VAR> <process>` inside the add-on.
- RAM or CPU: `measure.sh` inside the add-on.

Read `references/evidence.md` before you quote a number or when Docker is missing. Ask the reporter
only for what you cannot reproduce.

## 3. Plan

Search `.templates/` and the other add-ons for the same problem first (`git grep`, all file types).
Then take the lowest level that solves it, and say in one line which smaller version you rejected
and why:

1. a config value: option, schema constraint, existing env var
2. a setting the base image already reads
3. a few lines in a script that already runs
4. a new init script
5. a new service, wrapper or long-running process
6. custom protocol code, or patching someone else's internals

Levels 4-6 need a reason such as "upstream has no setting for this, and I checked". Before writing
code, answer: what happens on a host unlike this one (aarch64, no GPU, 64 MB `/dev/shm`, VM)? On
upgrade, for someone who configured this by hand? On the second boot? What am I assuming that the
script could detect? Then get Codex's read on the plan (`references/codex-review.md`).

## 4. Implement

Read the matching sections of `references/traps.md` (`grep '^## '` lists them): option passing,
app-owned config, stored data, ingress, shell, Dockerfile, Chromium. Bump `version` and add the
CHANGELOG entry in the same commit as the fix. Then:

- `validate.sh [addon...]` lints what the change adds, before or after committing. `INCOMPLETE`
  means that a linter did not run: it is not a pass.
- `run_image.sh <addon>` on the result, with `--full` if the Dockerfile changed. Run it twice for a
  second boot. For an upgrade, give it the old user data and the old `options.json` as last
  argument, otherwise it tests the new defaults. Exercise the behaviour you changed and the
  failure the report described, not only the start page. Without Docker, test the app process as in
  `references/evidence.md` and say that this is all you tested.

## 5. Simplify

Read your own diff once more. Can it delete instead of add? Is it larger than the problem? Does it
repeat something in `.templates/` or a sibling, or look unlike the code beside it? Will it survive
the base image moving? Removing a guard needs the same evidence as adding one.

## 6. Codex reviews the diff (full loop)

`references/codex-review.md` has the invocation. Always ask what breaks **and** what to delete.
Then sort the objections: "this is wrong" gets fixed; "this is undefended" needs a case you can
name. Reviews push towards more code, so repeat step 5 on what the review added, then
`validate.sh` and the test.

## 7. Open the PR

- CI runs the CHANGELOG, linter and image build jobs only when a top-level `<addon>/config.*`
  changed. Otherwise they are skipped, which is not a pass. No job checks the version bump.
- The body says what was tested and how, what was not, and how to undo the riskiest part. Mention
  anything that cannot be undone, such as a data migration.
- CodeRabbit and Codex do not review a draft on their own: mark the PR **ready**. CodeRabbit also
  skips titles containing `[nobuild]`, `bump` or `dependabot`. For a change that must
  not publish an image, put `[nobuild]` in the squash commit message instead. Never do that for a
  version bump: no image would be built.

## 8. Reviews

`pr_review.sh status <PR>` shows the checks, whether each bot reviewed **the current commit**, and
the open threads. `list` prints the comments; `watch` polls the checks when nothing else will wake
you.

- A green PR may be unreviewed: a rate-limited CodeRabbit run fails nothing (#3394 merged that
  way). Ask again with `@coderabbitai review` once the limit resets (the bot's comment says when),
  and `@codex review`. If a review never arrives, say so in the report.
- Reproduce each claim before agreeing or disagreeing. Bots are often right and sometimes
  confidently wrong. Fix it, or decline with the evidence.
- `reply` on the thread, then `resolve` it, whether fixed or declined. Everything posted is in
  English.
- Codacy is red on many PRs and blocks nothing. Fix only real findings in lines you changed.

## 9. Merge and after

Merge only when the maintainer asked for it, and **squash**: one commit per PR is
easier to revert or reland. Then run `post_merge_check.sh <PR>`. It waits for the Builder and checks that the change is
still on master, because the builder reverts a push whose build fails, even for a registry outage. On a failure, read the `Image build failed` issue it prints and fix on a new branch.

A passing build shows that the image builds, not that the change works. Where the add-on is
installed and may be updated, repeat the measurement from step 2 once the new version runs there
(check its `version` in the Supervisor `/addons` API first, see `references/evidence.md`). Otherwise
report that this was not done.

## 10. Report

Lead with what does not work or was left out. For each claim say which it is: **Verified** (ran it
and saw the result), **Checked** (lint, parse, build) or **Assumed**. Typical gaps to name: aarch64
at runtime, a real Home Assistant ingress session, a real backup and restore.

When a shipped fix needed a second PR, or a reviewer caught a trap missing from
`references/traps.md`, add it there in that PR: the rule and the PR number, in a line or two.
