#!/usr/bin/env bash
# Always exits 0: a failing postCreateCommand makes VS Code skip the rest of its container setup.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 0

run_step() {
  echo "==> $1"
  "${@:2}" || echo "WARNING: '$1' failed (continuing)" >&2
}

update_submodules() {
  # The command itself lives in a submodule, which a fresh clone doesn't have yet.
  [[ -e git-configuration/.git ]] || git submodule update --init git-configuration || return
  git-configuration/bin/git-sub-update
}

link_git_commands() {
  local completions="${HOME}/.local/share/bash-completion/completions"
  mkdir -p "${HOME}/.local/bin" "${completions}"
  ln -sfn "${PWD}"/git-configuration/bin/git-* "${HOME}/.local/bin/"
  ln -sfn "${PWD}"/git-configuration/completions/git-* "${completions}/"
}

install_claude() { curl -fsSL https://claude.ai/install.sh | bash; }

run_step "Submodules" update_submodules
run_step "Git commands" link_git_commands
run_step "Claude Code" install_claude
run_step "Vim plugins" bash .devcontainer/setup_vim.sh
exit 0
