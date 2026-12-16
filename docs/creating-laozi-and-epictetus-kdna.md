# 老子与爱比克泰德参考 KDNA 的创建说明

> **历史归档记录（Archived Pre-`0.6.0` Record）：** 下面两件早期示范资产（`@aikdna/laozi-wuwei@0.1.1`、`@aikdna/epictetus-control-and-character@0.1.1`）及 `@aikdna/verification-scope@0.1.5` 均已从公开面撤下，其历史字节仅保留在仓库 Git 历史中，不再属于现行公开索引或下载面。
> 当前官方公开作品为中英双语 **《AIKDNA白皮书》**（仓库当前冻结索引 `v2.2.0`，下一目标发布 `v2.2.1` 校验和待发布回填）及配套中英双语示范体系（`human-writing-system`、`code-review-system`、`fde-enterprise-ai-delivery`、`production-release-gate`），详见 [`../README.md`](../README.md) 与 [`../references/public/kdna-whitepaper/README.md`](../references/public/kdna-whitepaper/README.md)。下文“技术构建”中的 `kdna plan-load` / `kdna load` 为已退役的早期 `0.1.0` 命令，仅作历史备忘。

本仓库此前提供两个公开参考资产：

- `@aikdna/laozi-wuwei@0.1.1`
- `@aikdna/epictetus-control-and-character@0.1.1`

它们用于展示来源记录、结构化判断、边界、打包、验证、LoadPlan 和 Runtime
Capsule 互操作，不是官方哲学解释、真人背书、行为价值证明或使用推荐。

本文说明这两个参考资产；它们由较旧的工具链重建，且被当时约定的候选图以
`READ_CORE_INVALID` 拒收。仓库此前另有**当前契约**条目
`@aikdna/verification-scope@0.1.5`（`unpublished_candidate`，经当前正式创建
流程产生并由当时绑定的 Core 接受）；该条目同样已随本轮一并撤下，其目录级
README 不再位于工作树中，只能从 Git 历史读取。

## 来源与作者边界

两个资产由 AI 创作流程产生，`human_review=false`。创建者不是老子或爱比克泰德
的代言人；内容是有明确边界的现代解释。

老子资产以《道德经》古代文本、Chinese Text Project 章次文本和 Project
Gutenberg 的 James Legge 公版译本作创作参考。爱比克泰德资产以《手册》《论说集》
及 Project Gutenberg、Scaife Viewer、Perseus 的公共材料作参考。运行时 payload
没有把原典或译本复制成知识库。

## 判断范围

老子资产围绕复杂局势中的干预强度、继续、减力、等待和停止，明确排除把“无为”
误解为面对安全事件、暴力、医疗紧急情况、骚扰、虐待或不可转让义务时的不作为。

爱比克泰德资产围绕直接支配、可以影响与外部决定的区分，以及不确定条件下的负责
行动，明确排除受害者归责、情绪压抑、逃避责任，以及把制度问题缩减为个人心态。

这些选择被表达为有作用域的判断单元、边界、风险、场景和自检，而不是名言集合。

## 技术构建

0.1.1 文件由保留的创作材料通过公开 Studio 与 Core 工具链重建。精确工具链、
Git 坐标、npm 完整性和制品摘要记录在
[`rebuild-receipt-2026-07-18.json`](../evidence/rebuild-receipt-2026-07-18.json)。

每个文件可以用当前兼容工具链执行：

```bash
kdna validate ./asset.kdna
kdna plan-load ./asset.kdna --json
kdna load ./asset.kdna --profile=compact --as=json
```

技术有效只说明对应容器、完整性、授权计划和投影合同成立。它不说明解释正确、
Agent 已采用其中判断，或结果获得任何人的偏好。

## 公开来源

- Chinese Text Project: https://ctext.org/dao-de-jing/zh
- Project Gutenberg, *Tao Teh King*: https://www.gutenberg.org/ebooks/216
- Project Gutenberg, Epictetus: https://www.gutenberg.org/ebooks/10661
- Scaife Viewer, *Enchiridion*: https://scaife.perseus.org/reader/urn:cts:greekLit:tlg0557.tlg002.perseus-grc2:1.1/
- Perseus, *Discourses*: https://www.perseus.tufts.edu/hopper/text?doc=urn:cts:greekLit:tlg0557.tlg001.perseus-eng1:1.28
