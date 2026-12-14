# dotfiles

My macOS setup (zsh + Homebrew).

| Path | Goes to |
|---|---|
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/.zprofile` | `~/.zprofile` |
| `git/.gitconfig` | `~/.gitconfig` |
| `Brewfile` | apps & CLI tools installed by `brew bundle` |

## Install

```bash
git clone https://github.com/lxyoon/dotfiles ~/code/dotfiles && ~/code/dotfiles/install.sh
```

Existing files are moved to `*.bak` before linking. Secrets go in `~/.zshrc.local`, which is sourced by `.zshrc` and git-ignored.
