export PATH="$HOME/.local/bin:$PATH"

# New parallel task: Claude in its own git worktree, starting in plan mode. Usage: cw fix-login
alias cw='claude --permission-mode plan -w'
# Second opinion: Codex reviews the uncommitted changes in this repo.
alias cr='codex review --uncommitted'

# Machine-only secrets/tokens live here (not in git)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
