#!/usr/bin/env bash
# Install the Divergent skills for Hermes Agent.
# Usage: install/hermes.sh            (personal: ~/.hermes/skills/divergent)
#        install/hermes.sh --project  (this project: .hermes/skills/divergent)
# Docs: https://hermes-agent.nousresearch.com/docs/user-guide/features/skills
set -euo pipefail
. "$(dirname "$0")/_install.sh"
if [ "${1:-}" = "--project" ]; then
  install_pack "$PWD/.hermes/skills/divergent"
else
  install_pack "${HERMES_HOME:-$HOME/.hermes}/skills/divergent"
fi
