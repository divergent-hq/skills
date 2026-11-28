#!/usr/bin/env bash
# Install the Divergent skills for opencode.
# Usage: install/opencode.sh            (personal: ~/.config/opencode/skills)
#        install/opencode.sh --project  (this project: .opencode/skills)
# Docs: https://opencode.ai/docs/skills/
set -euo pipefail
. "$(dirname "$0")/_install.sh"
if [ "${1:-}" = "--project" ]; then
  install_pack "$PWD/.opencode/skills"
else
  install_pack "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills"
fi
