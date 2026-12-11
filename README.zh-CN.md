<div align="center">

# jot-down

**给 Claude Code 和 Codex 用的个人知识库 skill。**

说"记一下""查知识库""整理知识库"，agent 就把长期有用的技术知识写进、查出或整理到<br>
两个本地 git 仓库里的 Markdown 文件，同一件事只记一处。

[![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)](#安装)
[![Codex skill](https://img.shields.io/badge/Codex-skill-412991)](#安装)
[![Storage](https://img.shields.io/badge/storage-Markdown%20%2B%20git-lightgrey)](#库的结构)
[![Skill language](https://img.shields.io/badge/skill%20text-Chinese-red)](skills/jot-down/SKILL.md)
[![License](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#许可证)

[English](README.md) · 简体中文

[快速开始](#快速开始) · [用法](#用法) · [页面格式](#库的结构) · [Skill 正文](skills/jot-down/SKILL.md)

</div>

<br>

agent 写出的一页（取自评测数据 [`skills/jot-down/evals/files/`](skills/jot-down/evals/files/notes/network/tcp.md)）：

```markdown
# TCP
> 连接建立、关闭、拥塞控制的问题地图与结论。

## 连接关闭
- 主动关闭方进入 TIME_WAIT，持续 2MSL；Linux 上固定 60 秒，不可通过 sysctl 调整。（2026-09-01，查证：include/net/tcp.h TCP_TIMEWAIT_LEN）
- 服务端主动关闭是多数 TIME_WAIT 堆积的来源。（2026-09-01，看法）
```

<sub>暂无录制的演示。每条结论都带日期，以及能重新核对的出处（查证）或"看法"标记。正文用中文，技术名词保留英文。</sub>

## 目录

- [为什么需要 jot-down](#为什么需要-jot-down)
- [快速开始](#快速开始)
- [安装](#安装)
- [用法](#用法)
- [库的结构](#库的结构)
- [它会运行什么](#它会运行什么)
- [参与开发](#参与开发)
- [许可证](#许可证)

## 为什么需要 jot-down

和 agent 一起干活时，总会碰到值得留下的知识：某个协议为什么这样表现、从源码里挖出来的框架细节、内部工具怎么用。留在对话记录里，下个会话就找不到了；全倒进一个文件，重复和矛盾越堆越多，也分不清哪条查证过、哪条是多年前的猜测。

| 问题 | jot-down 怎么做 |
| --- | --- |
| 同一件事被记了三遍，说法还略有不同 | 写之前先用 `rg` 搜两个库，并入已有的页面和小节；同一件事只在一处 |
| 新记的内容和旧说法矛盾，悄悄覆盖了旧的 | agent 停下来，把新旧两种说法和各自出处摆出来，由你定留哪个 |
| 分不清一条笔记查证过没有、有多旧 | 每条结论都带日期，以及能重新核对的出处（链接、源码路径加符号、书名加章节）或"看法"标记 |
| 工作知识和通用知识混在一起 | 两个独立的 git 仓库：`notes/` 放通用技术知识，`notes-local/` 放公司和工作相关的知识；拿不准时进 `notes-local/`，并在回复里说一句 |
| 一次整理把想留的东西也改掉了 | "整理知识库"先给一屏建议清单，你确认哪几项才做哪几项 |

jot-down 只管这两个本地库：不同步、不推送、不负责备份，也不记个人偏好、只在某一个代码仓库里成立的事实和趋势判断。

## 快速开始

```sh
# 1. 安装 skill（以 Claude Code 为例，Codex 见「安装」）
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down

# 2. 建好两个库；skill 不会替你建
for lib in notes notes-local; do
  mkdir -p "${XDG_DATA_HOME:-$HOME/.local/share}/$lib"
  git -C "${XDG_DATA_HOME:-$HOME/.local/share}/$lib" init
done
```

完成后，在新会话里说"记一下：……"，agent 会把它归到对应的库、提交，并回复写到了哪个文件的哪一节。

## 安装

前置要求：`PATH` 上有 `git` 和 [`rg`](https://github.com/BurntSushi/ripgrep)。

```sh
git clone https://github.com/xiatiandeairen/jot-down.git
ln -s "$PWD/jot-down/skills/jot-down" ~/.claude/skills/jot-down   # Claude Code
ln -s "$PWD/jot-down/skills/jot-down" ~/.agents/skills/jot-down   # Codex
```

skill 正文（[`SKILL.md`](skills/jot-down/SKILL.md)）是中文，里面列的触发说法也是中文（"记一下""查知识库""整理知识库"）；用英文说时，靠 agent 识别出同样的意图。[`agents/openai.yaml`](skills/jot-down/agents/openai.yaml) 允许 Codex 隐式调用。

## 用法

| 你说 | 会发生什么 |
| --- | --- |
| "记一下：……" / "记进知识库：……" | 定归属、两个库都搜、并入或新建页面、提交；回复一行，写明库、文件和小节 |
| "查知识库：……" / "库里有没有……" | 两个库都搜；先引用库里的结论，带上日期、所在库和文件，再决定要不要补查；没命中就直说库里没有 |
| "整理知识库" | 列出建议动作（合并、拆分、改名、移动、在两个库之间移动、删除、标过时），每项一行，写涉及的文件和理由；只做你确认的那几项 |

一段示意对话（不是录制的真实会话），针对上面那页评测数据：

```text
你：   查一下知识库：线上服务器 TIME_WAIT 很多，能不能把 tcp_fin_timeout 调小来缩短？
agent：库里的结论是不能（notes/network/tcp.md › 连接关闭，2026-09-01，查证：
       include/net/tcp.h TCP_TIMEWAIT_LEN）：Linux 上 TIME_WAIT 固定 60 秒，
       不能通过 sysctl 调整。
```

要记的内容和库里某页矛盾时，agent 不写，先把旧说法及出处和新说法并排给你，问以哪个为准。它不收、并会告诉你该放哪的内容：

- 你本人的偏好、经验、教训：放进给 agent 的全局指令或 memory（`~/.claude/CLAUDE.md`、`~/.codex/AGENTS.md`）。
- 只在某一个代码仓库里成立的事实：放进该项目的 memory 或 `AGENTS.md`。
- 过几个月就会变的趋势判断。
- 对话里出现、但你没说要记的知识：不写，回复末尾提一句"可以记进知识库"。

## 库的结构

两个库都在 `${XDG_DATA_HOME:-~/.local/share}` 下；agent 每次都先解析实际路径，不按默认值猜。

```text
notes/                 通用技术知识（协议、语言、架构、读书笔记）
  network/
    tcp.md
    assets/            图片，用相对路径引用
  swift/
    concurrency.md
notes-local/           公司和工作相关的知识（内部工具、业务背景、内部代号）
  internal/
    ci.md
```

- 每页第一行 `# 标题`，第二行 `> 一句话说明本页范围`。这两行同时是目录，所以库里不另建索引文件。
- 目录按主题命名，英文小写短横线，最多两层；一个主题多到要翻屏才找得到一节时再拆页。
- 两个库是各自独立的 git 仓库，要不要备份、备份到哪里，你可以分别决定。

## 它会运行什么

- `rg`：搜两个库。
- 每次写入后 `git -C <库> add -A . && git -C <库> commit -m "docs: …" -- .`，改了几个库就提交几个；该库 `git status --short` 无输出才算写完。提交只涉及库目录。

不发网络请求，从不推送。

## 参与开发

场景评测在 [`skills/jot-down/evals/evals.json`](skills/jot-down/evals/evals.json)：每条给出一句针对 `evals/files/` 里假知识库的输入（`setup.sh` 把它们变成 git 仓库）和预期行为。改 `SKILL.md` 后，重跑相关场景，对比改前改后的行为。

## 许可证

可任选 [Apache License, Version 2.0](LICENSE-APACHE) 或 [MIT license](LICENSE-MIT)。
