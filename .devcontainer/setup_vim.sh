#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
vim_dir="${HOME}/.vim"
mkdir -p "${vim_dir}"/{autoload,backup,colors,plugged}
ln -sfn "${repo}/vim_configuration/it-basic.vimrc" "${HOME}/.vimrc"
curl -fsSL https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim -o "${vim_dir}/autoload/plug.vim"

# -es keeps vim from stopping at a "Press ENTER" prompt when there is no terminal.
vim -es -u "${HOME}/.vimrc" -c 'PlugInstall --sync' -c 'qa!' < /dev/null

# YCM's regex module needs newer setuptools and packaging than Noble ships; use them for this build only.
build_deps="$(mktemp -d)"
trap 'rm -rf "${build_deps}"' EXIT
/usr/bin/python3 -m pip install --quiet --target "${build_deps}" setuptools packaging
PYTHONPATH="${build_deps}" /usr/bin/python3 "${vim_dir}/plugged/YouCompleteMe/install.py"
