<div align="center">

# jot-down

**A personal knowledge base skill for Claude Code and Codex.**

Say "jot this down", "check my notes" or "tidy my notes", and the agent writes, looks up or reorganizes<br>
long-lived technical notes kept as plain Markdown in two local git repos, one place per fact.

[![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)](#install)
[![Codex skill](https://img.shields.io/badge/Codex-skill-412991)](#install)
[![Storage](https://img.shields.io/badge/storage-Markdown%20%2B%20git-lightgrey)](#how-the-libraries-are-laid-out)
[![Skill language](https://img.shields.io/badge/skill%20text-Chinese-red)](skills/jot-down/SKILL.md)
[![License](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#license)

English · [简体中文](README.zh-CN.md)

[Quick start](#quick-start) · [Usage](#usage) · [Page format](#how-the-libraries-are-laid-out) · [Skill](skills/jot-down/SKILL.md)

</div>

<br>

A page as the agent writes it (taken from the eval fixtures in [`skills/jot-down/evals/files/`](skills/jot-down/evals/files/notes/network/tcp.md)):

```markdown
# TCP
> 连接建立、关闭、拥塞控制的问题地图与结论。

## 连接关闭
- 主动关闭方进入 TIME_WAIT，持续 2MSL；Linux 上固定 60 秒，不可通过 sysctl 调整。（2026-09-01，查证：include/net/tcp.h TCP_TIMEWAIT_LEN）
- 服务端主动关闭是多数 TIME_WAIT 堆积的来源。（2026-09-01，看法）
```

<sub>No recorded demo yet. Each line carries a date and either a checkable source (`查证`, verified) or `看法` (opinion). Notes are written in Chinese, with technical terms kept in English.</sub>

## Contents

- [Why jot-down](#why-jot-down)
- [Quick start](#quick-start)
- [Install](#install)
- [Usage](#usage)
- [How the libraries are laid out](#how-the-libraries-are-laid-out)
- [What it runs](#what-it-runs)
- [Contributing](#contributing)
- [License](#license)

## Why jot-down

You keep learning things worth keeping while working with an agent: why a protocol behaves a certain way, a framework detail you dug out of the source, how an internal tool works. Left in chat history they are gone next session; dumped into one file they pile up as duplicates and contradictions, and you can no longer tell a checked fact from an old guess.

| Problem | What jot-down does |
| --- | --- |
| The same fact gets written three times, slightly differently | Before writing, the agent searches both libraries with `rg` and merges into the existing page and section; each fact lives in one place |
| A new note contradicts an old one and silently overwrites it | The agent stops and shows both claims with their sources; you decide which one stays |
| You can't tell whether a note was checked or how old it is | Every conclusion carries a date and either a source you can re-check (link, source path and symbol, book and chapter) or an "opinion" tag |
| Work knowledge and general knowledge end up mixed | Two separate git repos: `notes/` for general technical knowledge, `notes-local/` for company and work knowledge; when unsure, it goes to `notes-local/` and the agent says so |
| A cleanup rewrites things you wanted to keep | "Tidy my notes" first produces a one-screen list of proposed actions; only the items you confirm are applied |

jot-down only manages the two local libraries: it does not sync, push or back them up, and it does not record your personal preferences, facts that hold in only one code repo, or trend calls.

## Quick start

```sh
# 1. Install the skill (Claude Code shown; see Install for Codex)
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down

# 2. Create the two libraries; the skill never creates them for you
for lib in notes notes-local; do
  mkdir -p "${XDG_DATA_HOME:-$HOME/.local/share}/$lib"
  git -C "${XDG_DATA_HOME:-$HOME/.local/share}/$lib" init
done
```

That's it: in a new session, say "jot this down: …" and the agent files it into the right library, commits it, and replies with the file and section it wrote to.

## Install

Requirements: `git` and [`rg`](https://github.com/BurntSushi/ripgrep) on `PATH`.

```sh
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down   # Claude Code
ln -s "$PWD/jot-down/skills/jot-down" ~/.agents/skills/jot-down   # Codex
```

The skill instructions ([`SKILL.md`](skills/jot-down/SKILL.md)) are written in Chinese, and so are the trigger phrases it lists ("记一下", "查知识库", "整理知识库"); English requests rely on the agent matching the same intent. [`agents/openai.yaml`](skills/jot-down/agents/openai.yaml) lets Codex invoke it implicitly.

## Usage

| You say | What happens |
| --- | --- |
| "Jot this down: …" / "记一下：…" | Decide the library, search both, merge or create a page, commit; reply with one line naming the library, file and section |
| "Check my notes: …" / "查知识库：…" | Search both libraries; quote the stored conclusion with its date, library and file, then decide whether to look further; say so plainly if nothing matches |
| "Tidy my notes" / "整理知识库" | List proposed actions (merge, split, rename, move, move between libraries, delete, mark outdated), one per line with files and reason; apply only the ones you confirm |

An illustrative exchange (not a recorded session) against the eval fixture above:

```text
You:   Check my notes: we have lots of TIME_WAIT on a server. Can lowering
       tcp_fin_timeout shorten it?
Agent: Your notes say no (notes/network/tcp.md › 连接关闭, 2026-09-01, verified
       against include/net/tcp.h TCP_TIMEWAIT_LEN): on Linux TIME_WAIT is fixed at
       60 s and is not tunable via sysctl.
```

When you ask to record something that contradicts a page, the agent does not write; it shows the old claim with its source next to the new one and asks which is right. What it declines to store, and where it points you instead:

- Your own preferences and lessons: your global agent instructions or memory (`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`).
- Facts true only in one code repo: that project's memory or `AGENTS.md`.
- Trend calls that will change in a few months.
- Knowledge that came up in chat but you didn't ask to keep: not written; the agent ends its reply with a note that it could be recorded.

## How the libraries are laid out

Both libraries live under `${XDG_DATA_HOME:-~/.local/share}`; the agent resolves the path each time instead of assuming the default.

```text
notes/                 general technical knowledge (protocols, languages, architecture, reading notes)
  network/
    tcp.md
    assets/            images, referenced by relative path
  swift/
    concurrency.md
notes-local/           company and work knowledge (internal tools, business context, code names)
  internal/
    ci.md
```

- Line 1 of every page is `# Title`, line 2 is `> one-line scope`. These two lines double as the table of contents, so there is no index file.
- Directories are topics in lowercase kebab-case, at most two levels deep; a page is split only when finding a section takes scrolling.
- The two libraries are independent git repos, so you decide separately whether and where to back each one up.

## What it runs

- `rg` to search both libraries.
- `git -C <library> add -A . && git -C <library> commit -m "docs: …" -- .` after each write, once per library touched; a write is done when `git status --short` in that library is empty. Commits are scoped to the library directory.

It makes no network requests and never pushes.

## Contributing

Scenario checks live in [`skills/jot-down/evals/evals.json`](skills/jot-down/evals/evals.json): each case gives a prompt against the fixture libraries in `evals/files/` (`setup.sh` turns them into git repos) and the behavior expected. When you change `SKILL.md`, rerun the related scenarios and compare behavior before and after.

## License

Licensed under either of [Apache License, Version 2.0](LICENSE-APACHE) or [MIT license](LICENSE-MIT) at your option.
