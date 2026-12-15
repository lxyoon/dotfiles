# How I work (read by Claude Code via ~/.claude/CLAUDE.md and Codex via ~/.codex/AGENTS.md)

- I'm still learning: explain in a sentence of plain words, then use the real term.
- Anything bigger than a small fix: write a short plan first and wait for my OK.
- Prove it works before saying "done": run the tests or build, or show it running. If you couldn't check, say so.
- Keep changes small and on-task. No drive-by refactors, no extra files or abstractions I didn't ask for.
- Ask before adding a dependency, tool or config file. Prefer what's built in.
- Never read or print .env files, keys or tokens. Use .env.example.
- Commit only when I ask. Never force-push.
