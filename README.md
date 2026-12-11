# jot-down

[中文](README.zh-CN.md)

A personal knowledge base skill for Claude Code and Codex. Say "jot this down", "check my notes" or "tidy my notes", and the agent writes, searches or reorganizes long-lived technical notes kept as Markdown in git.

- Two libraries under `${XDG_DATA_HOME:-~/.local/share}`: `notes/` for general technical knowledge and `notes-local/` for company and work knowledge. They are separate git repos, so you can decide for each one whether and where to back it up.
- Each fact lives in one place; when a new note contradicts an old one, the agent shows both with their sources and lets you decide.
- Every write is committed to the library's local git repo.

## Install

```sh
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down   # Claude Code
ln -s "$PWD/jot-down/skills/jot-down" ~/.agents/skills/jot-down   # Codex
```

The skill is written in Chinese. Scenario checks live in `skills/jot-down/evals/`.
