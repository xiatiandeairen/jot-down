# jot-down

[中文](README.zh-CN.md)

A personal knowledge base skill for Claude Code and Codex. Say "jot this down", "check my notes" or "tidy my notes", and the agent writes, searches or reorganizes long-lived technical notes kept as Markdown in git.

- Two libraries under `${XDG_DATA_HOME:-~/.local/share}`: `notes/` for general knowledge you may sync to a remote, and `notes-local/` for work-related knowledge that stays on this machine.
- Each fact lives in one place; when a new note contradicts an old one, the agent shows both with their sources and lets you decide.
- Every write is committed locally; nothing is pushed unless you ask.

## Install

```sh
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down   # Claude Code
ln -s "$PWD/jot-down/skills/jot-down" ~/.agents/skills/jot-down   # Codex
```

The skill is written in Chinese. Scenario checks live in `skills/jot-down/evals/`.
