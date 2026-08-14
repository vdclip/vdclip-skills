#!/usr/bin/env bash
# Repo gate: the skill must have valid frontmatter, no broken relative links, and must
# still build into a bundle shaped the way the Agent Skills spec requires.
set -uo pipefail
cd "$(dirname "$0")/.."

failures=0

fail() {
  echo "FAIL: $*" >&2
  failures=$((failures + 1))
}

# --- frontmatter -------------------------------------------------------------
# A skill without `name` and `description` is invisible: the host reads exactly those two
# to decide whether to load it at all.
skill="skills/vdclip/SKILL.md"
if [[ ! -f $skill ]]; then
  fail "$skill is missing"
else
  head -1 "$skill" | grep -qx -- '---' || fail "$skill does not open with a frontmatter fence"
  frontmatter=$(awk 'NR>1 && /^---$/{exit} NR>1' "$skill")
  for key in name description; do
    grep -q "^$key:" <<<"$frontmatter" || fail "$skill frontmatter has no '$key'"
  done
  grep -q '^name: vdclip$' <<<"$frontmatter" || fail "$skill frontmatter name must be 'vdclip'"
fi

# --- relative links ----------------------------------------------------------
# A dead reference link is worse than a missing one: the agent burns a turn opening a file
# that is not there, then improvises.
while IFS= read -r source_file; do
  while IFS= read -r target; do
    [[ -z $target ]] && continue
    resolved="$(dirname "$source_file")/${target%%#*}"
    [[ -e $resolved ]] || fail "$source_file links to missing $target"
  done < <(grep -oE '\]\([^)#][^)]*\)' "$source_file" \
    | sed -E 's/^\]\(//; s/\)$//' \
    | grep -vE '^(https?:|mailto:)')
done < <(find . -name '*.md' -not -path './dist/*' -not -path './.git/*')

# --- github metadata ---------------------------------------------------------
# A malformed issue-form or workflow file is not rejected, it is ignored: blank issues come
# back, or CI just never runs. Skipped rather than failed where PyYAML is absent, since this
# has to stay runnable on a contributor's laptop.
if python3 -c 'import yaml' 2>/dev/null; then
  python3 - <<'PY' || fail "a .github yml file does not parse"
import glob, sys, yaml
bad = []
for path in glob.glob(".github/**/*.yml", recursive=True):
    try:
        if not yaml.safe_load(open(path)):
            bad.append(path)
    except yaml.YAMLError as err:
        bad.append(f"{path}: {err}")
for entry in bad:
    print(entry, file=sys.stderr)
sys.exit(1 if bad else 0)
PY
else
  echo "note: PyYAML missing, skipping .github yml parse" >&2
fi

# --- bundle layout -----------------------------------------------------------
# The spec requires one top-level folder with SKILL.md at its root. Uploads fail silently
# on a nested or flattened zip, so assert the layout rather than trusting build.sh.
if ./build.sh >/dev/null 2>&1; then
  entries=$(unzip -Z1 dist/vdclip.zip)
  grep -qx 'vdclip/SKILL.md' <<<"$entries" || fail "dist/vdclip.zip has no vdclip/SKILL.md at its root"
  grep -qvE '^vdclip/' <<<"$entries" && fail "dist/vdclip.zip has entries outside vdclip/"
else
  fail "build.sh did not complete"
fi

if ((failures > 0)); then
  echo "$failures check(s) failed." >&2
  exit 1
fi

echo "All checks passed."
