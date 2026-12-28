# configure_wsl
A colection of configution files

## Development

Open the folder in VS Code and choose "Reopen in Container". Then, in its terminal:

```bash
git sub-update                              # get the latest version of every submodule
try git debian                              # run a playbook on a clean, throwaway system
git sub-publish git-configuration "message" # commit and push a submodule and this repo
```

`try` accepts `wsl`, `git`, `vim`, `az` or `terraform`, then `ubuntu` (24.04, the default), `ubuntu-22.04`, `ubuntu-26.04`, `debian` or `kali`. Add `--shell` to look around afterwards. The `git sub-*` commands come from `git-configuration`. For `git sub-publish`, sign in to GitHub once with `gh auth login` if VS Code doesn't already share your credentials.
