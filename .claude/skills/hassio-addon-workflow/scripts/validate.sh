#!/usr/bin/env bash
# Lint what this branch changes, committed or not, and check the release bookkeeping.
#
#   validate.sh [addon...]      default: everything changed since the merge base with origin/master
#
# Only findings that the change ADDS are reported: many files here have old ones.
# Exit 0: passed. Exit 1: a check failed. Exit 3: nothing failed, but a linter could not run.
# Markdown is not linted: a CHANGELOG entry in the style of its neighbours already breaks MD022/MD032.
# It does not build or run the image: see run_image.sh.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 1
base=$(git merge-base origin/master HEAD) || { echo "no merge base: git fetch origin master" >&2; exit 1; }

paths=()
for a in "$@"; do
    [ -d "$a" ] || { echo "no such add-on: $a" >&2; exit 1; }
    paths+=("${a%/}/")
done
# The working tree, not HEAD: this is run before the commit as well as after it
mapfile -d '' -t changed < <({ git diff -z --name-only --no-renames "$base" -- "${paths[@]}"
    git ls-files -z --others --exclude-standard -- "${paths[@]}"; } | sort -zu)
[ "${#changed[@]}" -gt 0 ] || { echo "nothing changed since ${base:0:9}"; exit 1; }
echo "== ${#changed[@]} changed file(s) since ${base:0:9} =="

fail=0
declare -A ran=() missing=()
bad() { echo "  FAIL $*"; fail=1; }
at_base() { git show "$base:$1" 2> /dev/null; }

# tool <name> <PyPI package>: the installed linter, or the same one through uv
tool() {
    if command -v "$1" > /dev/null; then echo "$1"
    elif command -v uvx > /dev/null && uvx -q --from "$2" "$1" --version > /dev/null 2>&1; then echo "uvx -q --from $2 $1"
    fi
}
SHELLCHECK=$(tool shellcheck shellcheck-py)
HADOLINT=$(tool hadolint hadolint-bin)
YAMLLINT=$(tool yamllint yamllint)

# Every linter reads stdin, so the old and the new text are judged in the same context.
# Line numbers are removed: unchanged code that only moved is not a new finding.
lint_added() { # <name> <file> <command...>
    local name="$1" f="$2" old new added rc; shift 2
    [ $# -gt 0 ] || { missing[$name]=1; return; }
    new=$("$@" < "$f" 2>&1); rc=$?
    # 1 means findings; anything higher is the tool itself failing
    [ "$rc" -le 1 ] || { bad "$name could not check $f: $(head -1 <<< "$new")"; return; }
    old=$(at_base "$f" | "$@" 2>&1)
    ran[$name]=$((${ran[$name]:-0} + 1))
    added=$(comm -13 <(sed -E 's/^[^:]*:[0-9]+(:[0-9]+)?:? *//' <<< "$old" | sort) \
        <(sed -E 's/^[^:]*:[0-9]+(:[0-9]+)?:? *//' <<< "$new" | sort) | grep .)
    [ -z "$added" ] || { bad "$name: new in $f"; head -8 <<< "$added" | sed 's/^/         /'; }
}

declare -A addons=()
for f in "${changed[@]}"; do
    [[ "$f" =~ ^([^/]+)/config\.(json|ya?ml)$ ]] && addons[${BASH_REMATCH[1]}]=1
    if [ ! -f "$f" ] || [ -L "$f" ]; then continue; fi
    first=$(head -c 200 "$f" | tr -d '\0' | head -1)
    case "$f" in
    *.sh | */run | */finish | */autostart | */cont-init.d/*)
        [[ "$first" == *execlineb* ]] && continue # not shell
        out=$(bash -n "$f" 2>&1) || bad "bash -n: $out"
        ran[bash -n]=$((${ran[bash -n]:-0} + 1))
        # shellcheck disable=SC2086 # may be "uvx ... shellcheck"
        lint_added shellcheck "$f" $SHELLCHECK ${SHELLCHECK:+-x -f gcc -}
        ;;
    *.yaml | *.yml)
        # shellcheck disable=SC2086
        lint_added yamllint "$f" $YAMLLINT ${YAMLLINT:+-f parsable -}
        ;;
    *Dockerfile*)
        # shellcheck disable=SC2086
        lint_added hadolint "$f" $HADOLINT ${HADOLINT:+-}
        ;;
    *.md) ran["no linter (Markdown)"]=$((${ran["no linter (Markdown)"]:-0} + 1)) ;;
    *.json) jq empty "$f" 2> /dev/null || bad "not valid JSON: $f" ;;
    *.py) python3 -c 'import ast,sys; ast.parse(open(sys.argv[1]).read())' "$f" 2> /dev/null || bad "python syntax: $f" ;;
    esac
done

# An add-on whose files change without its config.* gets no CI build, and users get no update
for d in $(printf '%s\n' "${changed[@]}" | grep / | grep -vE '^\.|/(README|CHANGELOG|DOCS)\.md$' | cut -d/ -f1 | sort -u); do
    if [ -z "${addons[$d]:-}" ] && compgen -G "$d/config.*" > /dev/null; then
        echo "  WARN $d: changed without its config.*: no CI build, and no update for users until version is bumped"
    fi
done

changed_list=$(printf '%s\n' "${changed[@]}")
for a in "${!addons[@]}"; do
    cfg=$(compgen -G "$a/config.*" | head -1) || continue # removed add-on
    if ! out=$(python3 - "$cfg" 2>&1 <<'PY'
import sys, yaml
d = yaml.safe_load(open(sys.argv[1]))
extra = [k for k in (d.get("options") or {}) if k not in (d.get("schema") or {})]
print(d["version"], "options without a schema entry: " + ", ".join(extra) if extra else "")
PY
    ); then bad "$cfg: $(tail -1 <<< "$out")"; continue; fi
    version="${out%% *}"; [ "${out#* }" = "" ] || bad "$cfg: ${out#* }"
    old=$(at_base "$cfg" | python3 -c 'import sys,yaml; print((yaml.safe_load(sys.stdin) or {}).get("version",""))')
    [ "$version" != "$old" ] || echo "  WARN $a: version still $version, so Supervisor will not offer the update"
    if [ ! -f "$a/CHANGELOG.md" ] || ! grep -qxF "$a/CHANGELOG.md" <<< "$changed_list"; then bad "$a: CHANGELOG.md not updated (CI requires it)"
    elif ! grep -qF "## $version " "$a/CHANGELOG.md" && [ "$version" != "$old" ]; then echo "  WARN $a: no '## $version (date)' heading in CHANGELOG.md"; fi
done

for t in "${!ran[@]}"; do echo "  ran $t on ${ran[$t]} file(s)"; done
if [ "$fail" -ne 0 ]; then echo "== FAILED =="; exit 1; fi
if [ "${#missing[@]}" -gt 0 ]; then echo "== INCOMPLETE: not installed, so not checked: ${!missing[*]} =="; exit 3; fi
echo "== passed =="
