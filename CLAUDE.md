# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Ansible playbooks that configure a personal Debian-based machine (verified on Ubuntu 22.04 and Kali, WSL or native). Every playbook targets `localhost` and changes the real home directory and system packages, so test edits with `try` (see .devcontainer below) instead of running them directly.

## Commands

Playbooks resolve sibling files through `ansible_env.PWD`, so `cd` into the playbook's directory first. `-K` prompts for the sudo password, so these need an interactive terminal.

```bash
cd wsl-conf          && ansible-playbook wsl_conf.yml -e '{"lines_count": 2}'
cd git-configuration && ansible-playbook git-config.yaml -e "email=name.surname@domain.com" -K
cd vim_configuration && ansible-playbook vim-config.yaml -e "email=name.surname@domain.com" -K
cd az_cli_install    && ansible-playbook azure_cli_install.yaml -K
cd terraform_install && ansible-playbook terr_install.yaml -K
```

There are no automated tests or lint config. Check an edit without touching this machine:

```bash
ansible-playbook --syntax-check <playbook>
.devcontainer/bin/try git debian
```

`--check` is only a partial preview: most of the logic is in `shell` tasks, which it skips, so later tasks that use their registered output can fail.

## Submodules

`git-configuration`, `vim_configuration`, `terraform_install` and `az_cli_install` are submodules with their own GitHub repos; only `wsl-conf` lives in this one. A change to a submodule is committed and pushed there first, then the pointer is bumped here. The gitconfig template defines `git supdate` (update submodules from remote and merge) and `git spush` (push, including submodules).

## How the pieces interact

- `~/.bashrc`, `~/.profile` and `~/.vimrc` become symlinks into this checkout. Editing `wsl-conf/.bashrc`, `wsl-conf/.bh_profile` or `vim_configuration/it-basic.vimrc` takes effect live on a configured machine, and moving the checkout breaks them.
- Tools that append to `~/.bashrc`, such as `terraform -install-autocomplete` in `terr_install.yaml`, therefore modify the tracked `wsl-conf/.bashrc`.
- `wsl_conf.yml` deletes the existing `~/.bashrc` (and `~/.profile` when `lines_count` is 2) without a backup.
- The two-line Kali-style prompt spans three files: `lines_count` equal to 2 makes the playbook link `.bh_profile` as `~/.profile`, which exports `lines_promt=2` while sourcing `.bashrc`, which picks the prompt from it. Non-login shells don't read `~/.profile`, so they get the standard prompt.
- `lines_count` must be passed as JSON. The `lines_count=2` form in `wsl-conf/readme.md` arrives as a string, fails the `== 2` comparison (seen on Ansible 2.10) and silently skips the two-line setup.
- `git-config.yaml` overwrites `~/.gitconfig` from `it-basic-gitconfig.j2`, then adds the credential helper with `git config --global`: the Windows Git Credential Manager under WSL, a downloaded GCM `.deb` elsewhere.
- The git and vim playbooks derive the user's display name from the local part of `email`, so it needs the `name.surname@` form.
- `vim_configuration/personal.template` is generated from `it-bash-personal-template.j2` and gitignored; edit the `.j2`.

## .devcontainer

The devcontainer is for editing and linting; playbooks run in disposable containers started from it. Running one in the devcontainer itself would replace its `.bashrc` or `.gitconfig`. The commands below are scripts in `.devcontainer/bin`, on `PATH` inside the devcontainer and also runnable by path on the host.

- `try <wsl|git|vim|az|terraform> [ubuntu|debian|kali] [--shell]` runs a playbook from the working tree, uncommitted edits included, on a clean system. The playbook works on a copy, so the checkout is never modified. WSL-only branches are not exercised. A new playbook needs an entry in this script.
- `sub-update` puts every submodule on `main` at the latest pushed commit, skipping any with uncommitted, unreachable or diverged work.
- `sub-publish <submodule> "message"` commits and pushes a submodule and then its pointer here, after a confirmation prompt.

`post_create.sh` always exits 0 on purpose, because a failing `postCreateCommand` stops the rest of the container configuration; check its log for warnings. Claude Code's login, settings and sessions live in `~/.config/devcontainers/configure_wsl/claude` on the host, separate from the host's own `~/.claude`.
