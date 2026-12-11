# jot-down

[English](README.md)

给 Claude Code 和 Codex 用的个人知识库 skill。说"记一下""查知识库""整理知识库"，agent 就把长期有用的技术知识写进、查出或整理到用 git 管理的 Markdown 文件里。

- 两个库都在 `${XDG_DATA_HOME:-~/.local/share}` 下：`notes/` 放通用技术知识，`notes-local/` 放公司和工作相关的知识。两个库是各自独立的 git 仓库，要不要备份、备份到哪里，你可以分别决定。
- 同一件事只记在一处；新内容和旧说法矛盾时，agent 把两边和出处摆出来，由你定。
- 每次写入都提交到所在库的本地 git 仓库。

## 安装

```sh
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down   # Claude Code
ln -s "$PWD/jot-down/skills/jot-down" ~/.agents/skills/jot-down   # Codex
```

skill 正文是中文。场景评测在 `skills/jot-down/evals/`。
