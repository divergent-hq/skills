#!/usr/bin/env bash
# Install the Divergent skills for Claude Code.
# Usage: install/claude-code.sh            (personal: ~/.claude/skills)
#        install/claude-code.sh --project  (this project: .claude/skills)
# Docs: https://code.claude.com/docs/en/skills
set -euo pipefail
. "$(dirname "$0")/_install.sh"
if [ "${1:-}" = "--project" ]; then
  install_pack "$PWD/.claude/skills"
else
  install_pack "$HOME/.claude/skills"
fi
