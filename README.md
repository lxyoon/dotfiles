# dotfiles

My macOS setup (zsh + Homebrew).

| Path | Goes to |
|---|---|
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/.zprofile` | `~/.zprofile` |
| `git/.gitconfig` | `~/.gitconfig` |
| `Brewfile` | apps & CLI tools installed by `brew bundle` |
| `agents/AGENTS.md` | `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md` (same rules for both agents) |
| `git/hooks/pre-commit` | global gitleaks secret check (via `core.hooksPath`) |
| `ghostty/config` | `~/.config/ghostty/config` |
| `macos/` | `defaults.sh` (Mac tweaks) and `undo-defaults.sh` |

## Install

```bash
git clone https://github.com/lxyoon/dotfiles ~/code/dotfiles && ~/code/dotfiles/install.sh
```

Existing files are moved to `*.bak` before linking. Secrets go in `~/.zshrc.local`, which is sourced by `.zshrc` and git-ignored.
