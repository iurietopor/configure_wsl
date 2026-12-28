# configure_wsl
A colection of configution files

## Development

Open the folder in VS Code and choose "Reopen in Container". Then, in its terminal:

```bash
sub-update                              # get the latest version of every submodule
try git debian                          # run a playbook on a clean, throwaway system
sub-publish git-configuration "message" # commit and push a submodule and this repo
```

`try` accepts `wsl`, `git`, `vim`, `az` or `terraform`, then `ubuntu` (default), `debian` or `kali`. Add `--shell` to look around afterwards. For `sub-publish`, sign in to GitHub once with `gh auth login` if VS Code doesn't already share your credentials.
