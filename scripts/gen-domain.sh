#!/usr/bin/env bash
# Generate the glossary block of skills/divergent/references/domain.md
# from the product tables of the Divergent glossary (VOCABULARY.md).
#
# Usage:
#   scripts/gen-domain.sh <path-to-VOCABULARY.md>          write the block
#   scripts/gen-domain.sh <path-to-VOCABULARY.md> --check  fail when they disagree
#
# Why: the glossary is the one source of the product nouns. The pack must
# not drift from it. Run --check in the glossary repo's CI.
set -euo pipefail

src="${1:?usage: gen-domain.sh <VOCABULARY.md> [--check]}"
mode="${2:-write}"
here="$(cd "$(dirname "$0")/.." && pwd)"
dest="$here/skills/divergent/references/domain.md"
begin='<!-- BEGIN GENERATED: glossary -->'
end='<!-- END GENERATED: glossary -->'

# 1. Take the table rows of "## Product objects" and of "## Decision space, Library
#    and requests", and the Decision row of "## Work" (its product meaning only).
# 2. Remove internal references: decision-record numbers, "(a WorkOS user)",
#    any sentence about the internal build factory, and "the founder" (say "a person").
rows() { awk -v h="$1" 'index($0, h) == 1 {on=1; next} /^## /{on=0} on && /^\|/' "$src"; }
block="$( {
    rows '## Product objects'
    rows '## Decision space, Library and requests' | tail -n +3
    rows '## Work' | grep '^| \*\*Decision\*\* |' \
      | sed -E 's/\| Not a state\.[^|]*On an idea, a decision/| On an idea, a decision/'
  } | sed -E \
      -e 's/ ?\(ADR [0-9]+\)//g' \
      -e 's/ \(a WorkOS user\)//g' \
      -e 's/ In the factory only,[^|]*\|/ |/g' \
      -e 's/the founder gives/a person gives/g')"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
awk -v b="$begin" -v e="$end" -v body="$block" '
  $0 == b { print; print body; skip=1; next }
  $0 == e { skip=0 }
  !skip { print }
' "$dest" > "$tmp"

if [ "$mode" = "--check" ]; then
  if diff -u "$dest" "$tmp"; then
    echo "domain.md agrees with the glossary."
  else
    echo "domain.md disagrees with the glossary. Run scripts/gen-domain.sh <VOCABULARY.md>." >&2
    exit 1
  fi
else
  cp "$tmp" "$dest"
  echo "Wrote $dest"
fi
