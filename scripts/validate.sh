#!/usr/bin/env bash
# Universal Skills Pack — porting-standard validator.
#
# Runs the same set of gates locally and in CI. Each gate reports independently
# (PASS/FAIL with the offending file(s)); the script exits non-zero if ANY gate
# fails. No exotic deps: POSIX-ish bash + grep/find/sed/awk only. Works on Linux
# CI and on Windows via the Git-Bash / Bash tool.
#
# Usage:  bash scripts/validate.sh
# Root is resolved relative to this script, so it can be run from anywhere and
# CI runs the identical command from the repo checkout root.

set -u

# --- resolve repo root (parent of the scripts/ dir holding this file) --------
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
SKILLS_DIR="$ROOT/skills"

FAILS=0
gate_pass() { printf 'PASS  gate %s: %s\n' "$1" "$2"; }
gate_fail() { printf 'FAIL  gate %s: %s\n' "$1" "$2"; FAILS=$((FAILS + 1)); }

# strip a trailing CR (Windows line endings) from a value
strip_cr() { printf '%s' "$1" | tr -d '\r'; }

echo "== Skills Pack validation =="
echo "root: $ROOT"
echo

# ---------------------------------------------------------------------------
# Gate 1 — Frontmatter schema
#   every skills/*/SKILL.md has name: (== folder) and a non-empty
#   description: of <= 500 chars.
# ---------------------------------------------------------------------------
g1_problems=""
for dir in "$SKILLS_DIR"/*/; do
  [ -d "$dir" ] || continue
  folder=$(basename "$dir")
  f="$dir/SKILL.md"
  rel="skills/$folder/SKILL.md"
  if [ ! -f "$f" ]; then
    g1_problems="$g1_problems\n  - $rel: missing SKILL.md"
    continue
  fi
  name=$(strip_cr "$(sed -n 's/^name:[[:space:]]*//p' "$f" | head -1)")
  desc=$(strip_cr "$(sed -n 's/^description:[[:space:]]*//p' "$f" | head -1)")
  if [ -z "$name" ]; then
    g1_problems="$g1_problems\n  - $rel: missing or empty name:"
  elif [ "$name" != "$folder" ]; then
    g1_problems="$g1_problems\n  - $rel: name '$name' != folder '$folder'"
  fi
  if [ -z "$desc" ]; then
    g1_problems="$g1_problems\n  - $rel: missing or empty description:"
  else
    len=${#desc}
    if [ "$len" -gt 500 ]; then
      g1_problems="$g1_problems\n  - $rel: description is $len chars (> 500)"
    fi
  fi
done
if [ -z "$g1_problems" ]; then
  gate_pass 1 "frontmatter schema (name matches folder, description non-empty & <=500)"
else
  gate_fail 1 "frontmatter schema violations:"
  printf "%b\n" "$g1_problems"
fi

# ---------------------------------------------------------------------------
# Gate 2 — No donor paths, donor agents, or donor vocabulary in shipped content
#   Scans skills/ plus the root-level markdown docs (README, CHANGELOG, etc.).
# ---------------------------------------------------------------------------
DONOR_RE='docs/reference|docs/sessions|docs/reviews|docs/research|docs/_scratch|fresh_eyes_reviewer|side_jobs|[Dd]eck|PyQt|[Zz]eta'
g2_hits=$(grep -rnE "$DONOR_RE" "$SKILLS_DIR" 2>/dev/null || true)
g2_root_hits=$(grep -nE "$DONOR_RE" "$ROOT"/*.md 2>/dev/null || true)
if [ -z "$g2_hits" ] && [ -z "$g2_root_hits" ]; then
  gate_pass 2 "no donor paths/agents/vocabulary in skills/ or root docs"
else
  gate_fail 2 "donor references found:"
  # rewrite absolute paths to repo-relative for readable output
  printf '%s\n%s\n' "$g2_hits" "$g2_root_hits" | sed "s#^$ROOT/#  - #" | sed '/^$/d'
fi

# ---------------------------------------------------------------------------
# Gate 3 — No stray files: each skills/*/ contains exactly SKILL.md
# ---------------------------------------------------------------------------
g3_problems=""
for dir in "$SKILLS_DIR"/*/; do
  [ -d "$dir" ] || continue
  folder=$(basename "$dir")
  # every entry (files and subdirs) inside the skill dir
  while IFS= read -r entry; do
    base=$(basename "$entry")
    if [ "$base" != "SKILL.md" ]; then
      g3_problems="$g3_problems\n  - skills/$folder/$base"
    fi
  done <<EOF
$(find "$dir" -mindepth 1 -maxdepth 1)
EOF
done
if [ -z "$g3_problems" ]; then
  gate_pass 3 "no stray files (each skill dir holds only SKILL.md)"
else
  gate_fail 3 "unexpected files in skill dirs:"
  printf "%b\n" "$g3_problems"
fi

# ---------------------------------------------------------------------------
# Gate 4 — Link check: relative links in README/CONTRIBUTING resolve.
#   External http(s)/mailto and pure-anchor links are skipped.
# ---------------------------------------------------------------------------
g4_problems=""
for doc in README.md CONTRIBUTING.md; do
  docpath="$ROOT/$doc"
  [ -f "$docpath" ] || continue
  # pull out (target) portions of markdown links
  links=$(grep -oE '\]\([^)]+\)' "$docpath" 2>/dev/null | sed -E 's/^\]\(//; s/\)$//')
  [ -z "$links" ] && continue
  while IFS= read -r link; do
    [ -z "$link" ] && continue
    case "$link" in
      http://*|https://*|mailto:*|\#*) continue ;;  # external / anchor
    esac
    # drop any trailing anchor and surrounding whitespace / optional title
    target=$(printf '%s' "$link" | sed -E 's/[[:space:]].*$//; s/#.*$//')
    [ -z "$target" ] && continue
    if [ ! -e "$ROOT/$target" ]; then
      g4_problems="$g4_problems\n  - $doc -> $target (not found)"
    fi
  done <<EOF
$links
EOF
done
if [ -z "$g4_problems" ]; then
  gate_pass 4 "relative links in README/CONTRIBUTING resolve"
else
  gate_fail 4 "broken relative links:"
  printf "%b\n" "$g4_problems"
fi

# ---------------------------------------------------------------------------
# Gate 5 — Version discipline: VERSION is semver; CHANGELOG names it.
# ---------------------------------------------------------------------------
g5_problems=""
vfile="$ROOT/VERSION"
cfile="$ROOT/CHANGELOG.md"
if [ ! -f "$vfile" ]; then
  g5_problems="$g5_problems\n  - VERSION file missing"
else
  version=$(strip_cr "$(head -1 "$vfile")")
  version=$(printf '%s' "$version" | awk '{$1=$1};1')  # trim surrounding ws
  semver_re='^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?(\+[0-9A-Za-z.-]+)?$'
  if ! printf '%s' "$version" | grep -Eq "$semver_re"; then
    g5_problems="$g5_problems\n  - VERSION '$version' is not valid semver"
  else
    if [ ! -f "$cfile" ]; then
      g5_problems="$g5_problems\n  - CHANGELOG.md missing"
    elif ! grep -Fq "$version" "$cfile"; then
      g5_problems="$g5_problems\n  - CHANGELOG.md does not mention version '$version'"
    fi
  fi
fi
if [ -z "$g5_problems" ]; then
  gate_pass 5 "version discipline (semver VERSION present in CHANGELOG)"
else
  gate_fail 5 "version discipline violations:"
  printf "%b\n" "$g5_problems"
fi

# ---------------------------------------------------------------------------
# Gate 6 — No em dashes in shipped markdown (the plain-english rule, enforced).
#   Scans every .md in the repo (skills, root docs, evals). Use a period,
#   comma, colon, or parentheses instead.
# ---------------------------------------------------------------------------
EMDASH=$(printf '\342\200\224')
g6_hits=$(grep -rnF --include='*.md' --exclude-dir=.git "$EMDASH" "$ROOT" 2>/dev/null || true)
if [ -z "$g6_hits" ]; then
  gate_pass 6 "no em dashes in shipped markdown (plain-english rule)"
else
  gate_fail 6 "em dashes found (use a period, comma, colon, or parentheses):"
  printf '%s\n' "$g6_hits" | sed "s#^$ROOT/#  - #"
fi

# ---------------------------------------------------------------------------
echo
if [ "$FAILS" -eq 0 ]; then
  echo "== ALL GATES PASSED =="
  exit 0
else
  echo "== $FAILS GATE(S) FAILED =="
  exit 1
fi
