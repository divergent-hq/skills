#!/usr/bin/env bash
# Install the Divergent skills for Codex.
# Usage: install/codex.sh            (personal: ~/.agents/skills)
#        install/codex.sh --project  (this project: .agents/skills)
# Docs: https://learn.chatgpt.com/docs/build-skills
set -euo pipefail
. "$(dirname "$0")/_install.sh"
if [ "${1:-}" = "--project" ]; then
  install_pack "$PWD/.agents/skills"
else
  install_pack "$HOME/.agents/skills"
fi
