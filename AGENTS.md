# jot-down

个人知识库 skill：用户说"记一下""查知识库""整理知识库"时，agent 在两个本地 git 库里写入、查找、整理 Markdown 笔记。权威文档：[skills/jot-down/SKILL.md](skills/jot-down/SKILL.md)（skill 正文），[README.zh-CN.md](README.zh-CN.md)（给人看的介绍和安装）。

## 完成标准

没有自动检查。改了 `skills/jot-down/` 后，按 [evals/evals.json](evals/evals.json) 重跑相关场景，对比改前改后的行为，每条 `expect` 都满足才算完成。

## 硬约束

- `skills/jot-down/` 只放装给用户的文件，评测和假库放仓库根的 `evals/`（无检查）。
- SKILL.md 和评测数据只写通用做法，不写作者本人的环境（本机路径、同步方式、个人偏好）（无检查）。

## 先问人

- 改 `skills/jot-down/`：先复制一份改前的目录，改完重跑至少 2 条相关场景对比；skill 按 README 的安装方式经软链装进 `~/.claude/skills/`、`~/.agents/skills/`，合入 main 即对已装的会话生效。
- 改库的格式：两个库的名字和归属、页面前两行、结论的出处写法。用户已有的库按旧格式写成。
- 读写用户真实的知识库（`${XDG_DATA_HOME:-~/.local/share}` 下的 `notes/`、`notes-local/`）；测试用 `evals/files/` 的假库。

## 做什么读什么

| 任务 | 读 |
| --- | --- |
| 改写入、查、整理的行为，或收什么、不收什么 | skills/jot-down/SKILL.md |
| 加或改场景 | evals/evals.json，假库在 evals/files/ |
| Codex 下的显示名和隐式调用 | skills/jot-down/agents/openai.yaml |
| 改 README | README.md、README.zh-CN.md 两份一起改 |

## 坑

- `evals/files/setup.sh` 就地 `git init` 两个假库：直接跑会在本仓库里留下嵌套的 `.git`；先把 `evals/files/` 复制到临时目录，在副本上跑，`XDG_DATA_HOME` 指向副本。
- 两份 README 的示例页和示意对话取自 `evals/files/notes/network/tcp.md`：改了这页，README 里的引用跟着改。
