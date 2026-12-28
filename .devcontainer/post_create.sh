#!/usr/bin/env bash
# Always exits 0: a failing postCreateCommand makes VS Code skip the rest of its container setup.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 0

run_step() {
  echo "==> $1"
  "${@:2}" || echo "WARNING: '$1' failed (continuing)" >&2
}

install_claude() { curl -fsSL https://claude.ai/install.sh | bash; }

run_step "Submodules" .devcontainer/bin/sub-update
run_step "Claude Code" install_claude
run_step "Vim plugins" bash .devcontainer/setup_vim.sh
exit 0
