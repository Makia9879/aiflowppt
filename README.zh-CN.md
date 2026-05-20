# AIFlowPPT

[English](./README.md)

AIFlowPPT 是一个用于制作 **agent 生成的网页 PPT** 的项目骨架。

它把“让 agent 写一份 PPT”这件事拆成几个稳定对象：

- deck：一份具体 PPT
- deck notes：给人和 agent 交接的说明
- style pack：可复用的视觉风格与 HTML 骨架
- validator：自动校验脚本
- scripts：创建、预览、校验 deck 的工具

最终产物是普通 HTML 文件，可以直接用浏览器打开。

## 1. 需要提前准备

必需：

- macOS 或 Linux shell 环境
- Bash
- Node.js，用于运行内置校验脚本
- Google Chrome，用于本地预览
- 一个能读写文件、执行命令的 agent

可选：

- `guizang-ppt-skill`：如果你想使用上游更严格的 Guizang Swiss 校验和布局参考，可以配置它。
- Playwright 或 Chrome DevTools 自动化：只有当你的 agent 需要自动截图/视觉检查时才需要。AIFlowPPT 本身不会下载 Playwright 浏览器。

本地 Chrome 预览使用：

```text
chrome-data/
```

该目录已被 `.gitignore` 忽略。

## 2. 关于 Guizang PPT Skill

本项目内置一个 `guizang-swiss` Style Pack，来源于 Guizang 创建和维护的 `guizang-ppt-skill`。

上游项目：

```text
https://github.com/op7418/guizang-ppt-skill
```

AIFlowPPT 中的 `guizang-swiss` 是项目内副本，不是上游 skill 的实时镜像。它包含：

- `styles/guizang-swiss/index.html`：可预览的 starter HTML
- `styles/guizang-swiss/examples/reference.html`：参考快照
- `styles/guizang-swiss/STYLE.md`：风格规则
- `styles/guizang-swiss/VALIDATOR.md`：校验规则
- `styles/guizang-swiss/PROMPT.md`：给 agent 的生成说明
- `scripts/validators/guizang-swiss.mjs`：本地轻量校验器

如果你本地有上游 skill，可以设置：

```bash
export GUIZANG_PPT_SKILL_ROOT=/path/to/guizang-ppt-skill
```

设置后，`scripts/validate-deck.sh` 会优先使用上游 Swiss validator。没有设置也可以正常使用本项目内置校验。

## 3. 目录结构

```text
.
├── AGENTS.md
├── CONTEXT.md
├── README.md
├── README.zh-CN.md
├── LICENSE
├── decks/
│   └── {deck-slug}/
│       ├── NOTES.md
│       └── ppt/
│           ├── index.html
│           └── images/
├── styles/
│   └── {style-id}/
│       ├── STYLE.md
│       ├── VALIDATOR.md
│       ├── PROMPT.md
│       ├── index.html
│       └── examples/
├── scripts/
│   ├── new-deck.sh
│   ├── open-deck.sh
│   ├── validate-deck.sh
│   └── validators/
└── skills/
    └── aiflowppt-workflow/
```

## 4. 核心概念

**Deck**：一份具体 PPT，位于 `decks/{deck-slug}/`。

**Deck Notes**：`NOTES.md`，用于记录受众、目标、风格、素材、页面规划、校验状态和交接信息。

**Style Pack**：位于 `styles/{style-id}/` 的可复用风格。一个可用的 Style Pack 必须包含：

```text
STYLE.md
VALIDATOR.md
PROMPT.md
index.html
```

其中 `index.html` 是创建新 deck 时复制的 HTML 骨架。

**Validator**：由 `NOTES.md` 指定的校验脚本，通过 `scripts/validate-deck.sh` 执行。

## 5. 快速开始

创建一份 deck：

```bash
scripts/new-deck.sh product-workflow-overview guizang-swiss
```

会生成：

```text
decks/product-workflow-overview/
├── NOTES.md
└── ppt/
    ├── index.html
    └── images/
```

打开本地预览：

```bash
scripts/open-deck.sh product-workflow-overview
```

校验：

```bash
scripts/validate-deck.sh product-workflow-overview
```

## 6. 怎么指挥 agent 写 PPT

一个好的请求应该明确：

- deck 名称
- 使用哪个 style
- 受众是谁
- 要讲什么
- 原始素材在哪里
- 是否需要截图/图片
- 是否需要先规划页面

示例：

```text
使用 aiflowppt workflow。

创建 deck：product-workflow-overview
使用 style：guizang-swiss
受众：产品和工程评审
目标：解释当前流程和拟议改进
素材：docs/workflow.md 和 raw-screenshots/ 下的截图

先在 NOTES.md 里规划页面，再生成 ppt/index.html。
完成后运行 scripts/validate-deck.sh product-workflow-overview，
并用本地 Chrome 预览代表性页面。
```

继续修改已有 deck：

```text
使用 aiflowppt workflow。

继续 decks/product-workflow-overview。
先读 NOTES.md 和声明的 Style Pack。
优化第 3-5 页，保持相同 style-id 和 validator。
完成后运行校验，并更新 NOTES.md 说明修改内容。
```

## 7. 怎么创建自己的 Style Pack

Style Pack 是 AIFlowPPT 教 agent 使用某套 PPT 风格的方式。

创建一个目录：

```text
styles/{style-id}/
├── STYLE.md
├── VALIDATOR.md
├── PROMPT.md
├── index.html
└── examples/
    └── reference.html
```

`style-id` 使用小写英文 kebab-case，例如：

- `evidence-wall`
- `product-demo-dark`
- `quarterly-review`

每个文件的职责：

- `STYLE.md`：描述视觉系统、版式规则、图片规则、动效规则和禁用项。
- `VALIDATOR.md`：说明哪些规则能自动校验，哪些必须人工视觉检查。
- `PROMPT.md`：告诉 agent 如何用这个风格生成 deck。
- `index.html`：可预览 starter 骨架，新 deck 会复制它。
- `examples/reference.html`：可选的完整参考 deck 快照。

如果你已经有参考 PPT，可以这样指挥 agent：

```text
使用 aiflowppt workflow。

从 decks/reference-deck/ppt/index.html 提炼一个新的 Style Pack。
style-id 叫 evidence-wall。
创建 STYLE.md、VALIDATOR.md、PROMPT.md 和可预览的 index.html starter。
参考 skills/aiflowppt-workflow/references/style-pack-authoring.md。
然后用 scripts/new-deck.sh sample-evidence evidence-wall 创建样例 deck。
```

如果你还没有参考 PPT，可以先让 agent 设计 Style Pack：

```text
使用 aiflowppt workflow。

创建一个新的 Style Pack：product-demo-dark。
它用于产品演示型 PPT，重点承载截图和简短功能说明。
创建 STYLE.md、VALIDATOR.md、PROMPT.md 和一页可预览 index.html starter。
先使用 validator: basic，等规则稳定后再写专用 validator。
```

Style Pack 没有 `styles/{style-id}/index.html` 就不算可用。

验证一个 Style Pack：

```bash
scripts/new-deck.sh tmp-style-check {style-id}
scripts/validate-deck.sh tmp-style-check
rm -rf decks/tmp-style-check
```

## 8. Deck Notes 约定

每份 deck 都必须在 `NOTES.md` 里声明：

```md
## Style

- style-id: guizang-swiss
- validator: guizang-swiss
```

如果自定义风格还没有专门 validator，可以先用：

```md
## Style

- style-id: custom-style
- validator: basic
```

## 9. 脚本

创建 deck：

```bash
scripts/new-deck.sh <deck-slug> [style-id] [validator]
```

校验 deck：

```bash
scripts/validate-deck.sh <deck-slug>
```

打开 deck：

```bash
scripts/open-deck.sh <deck-slug>
```

如果默认调试端口 `9222` 被占用：

```bash
CHROME_DEBUG_PORT=9223 scripts/open-deck.sh <deck-slug>
```

## 10. 提交什么

建议提交：

- `decks/**/NOTES.md`
- `decks/**/ppt/index.html`
- `decks/**/ppt/images/**`
- `styles/**`
- `scripts/**`
- `skills/**`

不要提交：

- `chrome-data/`
- `tmp/`
- `screenshots/`
- 本地日志

## 11. 开源协议

MIT
