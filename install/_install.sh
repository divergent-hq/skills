#!/usr/bin/env bash
# Shared installer. Each client script calls: install_pack <target-skills-folder>
# It copies every folder in skills/ into the target, records the pack version
# in <skill>/.divergent-version, and moves an older copy to
# <target>/.divergent-backup/<skill>-<old version>-<UTC time>/ first.
set -euo pipefail

PACK="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(tr -d '[:space:]' < "$PACK/VERSION")"

install_pack() {
  local target="$1" stamp name old
  stamp="$(date -u +%Y%m%dT%H%M%SZ)"
  mkdir -p "$target"
  for dir in "$PACK"/skills/*/; do
    name="$(basename "$dir")"
    if [ -e "$target/$name" ]; then
      old="$(cat "$target/$name/.divergent-version" 2>/dev/null || echo unknown)"
      mkdir -p "$target/.divergent-backup"
      mv "$target/$name" "$target/.divergent-backup/$name-$old-$stamp"
      echo "Backed up $name ($old) to $target/.divergent-backup/$name-$old-$stamp"
    fi
    cp -R "$dir" "$target/$name"
    echo "$VERSION" > "$target/$name/.divergent-version"
  done
  echo "Installed Divergent skills $VERSION into $target"
}
