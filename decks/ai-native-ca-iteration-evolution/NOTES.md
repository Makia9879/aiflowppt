# AI-Native开发在CA的迭代演进

## Purpose

介绍 CA 工作区在 AI-Native 开发方式上的阶段性演进：从人工辅助、脚本化约束、容器化验证，到规格先行、技能化流程和多仓协作的持续迭代。

## Audience

CA 项目研发、平台工具维护者、需要理解 AI 辅助开发落地路径的技术管理者。

## Style

- style-id: guizang-swiss
- validator: guizang-swiss
- visual style: Swiss international style
- theme: IKB / Klein Blue
- Output: single-file HTML deck at `ppt/index.html`

## Source Materials

- CA 多仓工作区实践记录
- AIFlowPPT / agent workflow 约束
- 待补：具体时间线、关键案例、指标或截图素材

## Page Plan

20 分钟分享，中间和结束后预留讨论。整体表达要求：过程中性复盘，结论锋利。页面以图表呈现为主，避免大段文字。

1. Cover: AI-Native 开发在 CA 的迭代演进
2. 总论：人的判断前置，AI 受约束高强度执行
3. `0 -> 1`：一句话驱动的第一次跃迁
4. `0 -> 1` 的问题：AI 会凭空设计业务
5. `1 -> 60`：合规送检与性能优化分化
6. `1 -> 60` 的关键经验：标准交给 AI，瓶颈交给证据
7. `60 -> 100`：SDD 和 skills 让需求进入规格闭环
8. `60 -> 100` 的补丁：测试工具让编码细节可验证
9. `100 -> 101`：CA 产研流程的人机分工时间轴
10. 结论：人不退场，人把判断沉淀进规格、证据和验证工具

## Core Thesis

AI-Native 开发要求把人的判断前移到规格、证据和验证工具里，让 AI 在被约束的轨道上高强度执行。

## Milestone Narrative

### `0 -> 1`

使用 Claude Code。人先定义好代码骨架，所有需求上来后用一句话告诉 AI 开始实现。

阶段收益：

- 编码速度提升。
- 重复劳动可以交给 AI 执行。
- 人从直接写代码，部分转向指挥 AI 写代码。

阶段问题：

- AI 会自己凭空设计业务。
- 代码看起来完整，但业务准确性不稳定。
- 质量依赖人做大量复测和修正。

阶段经验：

- 只给一句话，AI 会自动补全缺失的业务世界。
- 这个阶段的实际状态是“AI 帮忙写，人负责兜底”。

### `1 -> 60`

进入合规送检和性能优化阶段。

合规送检：

- 合规标准可以直接给 AI。
- AI 按标准完成编码调整。
- 这部分效果较好，因为规则明确、验收边界清晰。

性能优化：

- 让 AI 自己分析性能优化点时，结论虚无缥缈，基本没有实际作用。
- 转折点是引入火焰图。
- 人用火焰图分析真实卡点，判断机制问题。
- 人和 AI 讨论缓存、复用、流程改造等方案。
- AI 执行具体代码改造。

阶段经验：

- 明确标准可以交给 AI。
- 模糊瓶颈必须先用证据定位。
- 性能优化不能让 AI 猜，要让 AI 执行基于证据的方案。

### `60 -> 100`

产品给 PRD 和 H5 源码，研发引入 SDD，并使用 skills 引导 AI 按流程工作。

核心流程：

- AI 先根据 PRD 和 H5 源码生成 spec。
- 研发根据 spec 和产品确认部分业务细节。
- 研发带着确认后的 spec 与 AI looping，推动编码落地。

阶段收益：

- 业务需求准确性明显提升。
- 需求准确性通过 spec 收敛，减少对口头解释的依赖。
- skills 把研发流程变成可复用的 AI 执行轨道。

阶段问题：

- spec 能提高业务需求准确性。
- 但编码细节准确性仍然差一点。

解决方案：

- 指挥 AI 单独写一份测试工具。
- 用测试工具跑一遍业务。
- 对比测试结果与业务期望。
- 让 AI 根据偏差分析问题并返工。

阶段经验：

- spec 解决“需求有没有讲清楚”。
- 测试工具解决“代码有没有按业务跑对”。
- 业务验证要从人肉复测，逐步变成可重复运行的工具。

### `100 -> 101`

未来畅想阶段。重点是分析当前产研流程，择出人参与和 AI 参与的步骤，逐步把人参与的部分用 AI 能力替换。

核心目标：

- 目标是逐步识别哪些人参与节点可以被 AI 替换。
- 对可替换部分，沉淀为流程、skills、脚本、模板和验证工具。
- 对不可替代部分，保留人的判断，并把判断结果前置为 AI 的输入约束。

最终产出物收束为三件套：

- `spec`
- `测试工具`
- `程序`

## Slide Outline And Speaker Notes

### 1. Cover: AI-Native 开发在 CA 的迭代演进

图表建议：`0 -> 1 -> 60 -> 100 -> 101` 里程碑轴。

Speaker note:

今天这页聚焦 CA 研发方式如何一步步走向 AI-Native。内容不做工具使用说明，也不做功能清单复盘。这里用 `0、1、60、100、101` 做里程碑，表达成熟度阶段。重点是每个阶段我们让 AI 做了什么，暴露了什么问题，又用什么机制把问题收住。

### 2. 总论：人的判断前置，AI 受约束高强度执行

图表建议：左侧“AI 自由发挥的风险”，右侧“规格 / 证据 / 验证工具约束的执行轨道”。

Speaker note:

这套经验最后会落到一个结论：AI-Native 要把人的判断前移，沉淀到规格、证据和验证工具里。AI 最擅长的是在清晰约束下高强度执行；最危险的是在业务边界不清时自己补全世界。所以这次分享过程中我们中性复盘每个阶段，最后给一个明确判断。

### 3. `0 -> 1`：一句话驱动的第一次跃迁

图表建议：人定义代码骨架 -> 一句话需求 -> Claude Code 执行 -> 人复测修正。

Speaker note:

第一步是从纯人工开发进入 Claude Code 辅助开发。人的做法是先把代码骨架定义好，然后需求来了，用一句话告诉 AI 开始实现。这个阶段的收益很直接：编码速度确实变快，很多重复劳动可以交给 AI。但这个阶段也很粗糙，AI 拿到的信息太少，只能根据自己的理解补业务。

### 4. `0 -> 1` 的问题：AI 会凭空设计业务

图表建议：输入不足、业务规则缺失、实现偏差、人工返工四象限。

Speaker note:

问题很快出现：AI 会凭空设计业务。缺少业务规则、边界条件和验收口径时，它会用通用经验去填空。结果就是代码看起来完整，但准确性不稳定。这个阶段真正的质量保障还是人：人做大量复测、发现偏差、再让 AI 修正。`0 -> 1` 的实际状态是“AI 帮忙写，人负责兜底”。

### 5. `1 -> 60`：合规送检与性能优化分化

图表建议：两条泳道。合规标准清晰，AI 可执行；性能瓶颈模糊，AI 自分析失效。

Speaker note:

进入 `1 -> 60` 后，场景分成两类。第一类是合规送检：合规标准明确，把标准给 AI，AI 按规则调整代码，这部分效果是好的。第二类是性能优化：一开始让 AI 自己分析性能点，效果很差。AI 会提出很多听起来合理但没有实际作用的优化建议，因为它没有真实运行证据。

### 6. `1 -> 60` 的关键经验：标准交给 AI，瓶颈交给证据

图表建议：火焰图 -> 人分析机制 -> 与 AI 讨论方案 -> AI 执行缓存 / 改造。

Speaker note:

性能优化的转折点来自火焰图。我们先用火焰图定位真实卡点，停止让 AI 猜哪里慢。人分析背后的机制，判断该做缓存、复用、还是流程改造；再和 AI 讨论具体方案，最后让 AI 执行代码改造。这里形成了一个重要经验：明确标准可以交给 AI，模糊瓶颈必须先用证据定位。

### 7. `60 -> 100`：SDD 和 skills 让需求进入规格闭环

图表建议：PRD/H5 源码 -> AI 生成 spec -> 研发与产品确认细节 -> 研发与 AI looping 编码。

Speaker note:

到 `60 -> 100`，我们引入 SDD 和 skills。产品给 PRD 和 H5 源码，AI 先根据 PRD/H5 生成 spec。研发拿 spec 和产品确认部分业务细节，再带着确认后的 spec 与 AI looping，推动编码落地。这个阶段最大的变化是：产品负责输入和口径确认，研发把 spec 转成与 AI 的执行循环。

### 8. `60 -> 100` 的补丁：测试工具让编码细节可验证

图表建议：业务期望 -> 测试工具 -> 实际结果 -> 偏差分析 -> AI 返工。

Speaker note:

但 spec 只能显著提高业务需求准确性，不能自动保证编码细节完全正确。解决办法是让 AI 单独写测试工具，用测试工具跑一遍业务链路。发现实际结果和业务期望不一致时，再让 AI 基于测试结果分析偏差并返工。这里的核心是把“人肉复测”变成“可重复运行的业务验证工具”。

### 9. `100 -> 101`：CA 产研流程的人机分工时间轴

图表建议：横向时间轴。字段包含产品产出物、AI 参与节点、人参与节点、研发过程产出物、研发最终产出物。此页是整套 PPT 的核心页。

| 时间轴阶段 | 产品产出物 | AI 参与节点 | 人参与节点 | 研发过程产出物 | 研发最终产出物 |
|---|---|---|---|---|---|
| 需求输入 | PRD、H5、验收口径 | 读取 PRD/H5/历史上下文，生成理解摘要 | 产品定义目标、边界、例外场景 | 需求理解摘要、澄清清单 | `spec` 输入 |
| 规格生成 | 口径修正、补充说明 | 生成 spec 初稿，补齐流程、接口、数据规则 | 研发根据 spec 向产品确认部分细节 | `spec.md`、接口草案、数据流 | `spec` |
| 方案设计 | 必要时补充业务约束 | 分析影响面、复用点、风险点 | 研发判断架构边界和机制方案，并与 AI looping | 技术方案、任务拆分、风险清单 | `spec` 更新 |
| 编码执行 | 无 | 按 spec 执行代码改造 | 研发控制范围，审查关键实现 | 代码变更、生成代码、配置变更 | `程序` |
| 业务验证 | 验收反馈 | 编写测试工具，跑业务链路，分析偏差 | 人定义预期并判断偏差性质 | 测试工具、测试数据、问题报告 | `测试工具` + 修正后的 `程序` |
| 交付沉淀 | 复盘结论 | 更新文档、skills、脚本、模板 | 人决定哪些经验沉淀为流程 | skills、脚本、规范、记忆 | 下一轮可复用的 `spec + 测试工具 + 程序` |

Speaker note:

`101` 是未来阶段，也是最重要的一页。我们要把 CA 当前产研流程画成时间轴：从需求输入、规格生成、方案设计、编码执行、业务验证到交付沉淀。每个阶段都标出产品产出物、AI 参与节点、人参与节点、研发过程产出物和最终产出物。最终产出物要收束成三件套：`spec、测试工具、程序`。未来的目标是逐步识别哪些人参与节点可以被 AI 替换，哪些必须继续由人判断，再把可替换部分沉淀成流程、skills、脚本和模板。

### 10. 结论：人不退场，人把判断沉淀进规格、证据和验证工具

图表建议：人的判断 -> spec / 火焰图 / 测试工具 / skills -> AI 高强度执行。

Speaker note:

回看这条路径，CA 的 AI-Native 演进主线很清晰：人的判断越来越前置，AI 的执行越来越受约束。`0 -> 1` 靠人复测兜底；`1 -> 60` 用合规标准和火焰图约束 AI；`60 -> 100` 用 spec 和测试工具约束 AI；`100 -> 101` 要把产研流程继续拆解，把更多人的经验沉淀为 AI 可执行、可验证、可复用的能力。结论就是：人不退场，人把判断沉淀进规格、证据和验证工具。

## Verification

Initialized on 2026-05-24 with:

```bash
scripts/new-deck.sh ai-native-ca-iteration-evolution guizang-swiss
```

Validation on 2026-05-24:

```bash
scripts/validate-deck.sh ai-native-ca-iteration-evolution
```

Result:

```text
Guizang Swiss validation passed: 10 slide(s).
```

Generated HTML on 2026-05-24:

- replaced the starter template with a 10-slide Guizang Swiss deck
- used native HTML/CSS diagrams for milestone axes, swimlanes, flow maps, flame-graph-style evidence, verification chain, and the `100 -> 101` product/R&D timeline
- no raster image asset was added; the current deck is diagram-first

Preview:

- opened in local Chrome at `decks/ai-native-ca-iteration-evolution/ppt/index.html`
- Chrome debug target confirmed the generated title loaded

Known visual risk:

- automated screenshot inspection was not completed because the available Playwright CLI blocks direct `file:` navigation; manually inspect representative slides in the open Chrome preview, especially slide 9's dense `100 -> 101` timeline
