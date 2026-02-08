# Contributing to Product OS

Thanks for your interest in contributing! Here's how to help.

## Ways to Contribute

**New commands** — Create a new skill in `framework/.claude/skills/{name}/SKILL.md`. Follow the patterns in existing skills.

**Better prompts** — Improve the instructions in existing SKILL.md files. The better the prompt, the better the output.

**CLAUDE.md templates** — Add stack-specific templates to `examples/` (e.g., `examples/claude-md-nextjs.md`, `examples/claude-md-django.md`).

**Hook recipes** — Share useful hook configurations for `.claude/settings.json`.

**Bug fixes** — If a command doesn't work well, open an issue describing what happened and what you expected.

## Guidelines

1. Keep skills focused — one job per skill
2. Write clear, specific instructions — Claude follows precise instructions better than vague ones
3. Test your changes by actually running them in Claude Code
4. Keep the README updated if you add new commands

## Pull Request Process

1. Fork the repo
2. Create a branch (`feat/new-command` or `fix/verify-prompt`)
3. Make your changes
4. Test in a real project with Claude Code
5. Submit a PR with a clear description of what changed and why
