# 工作流规则

> v6: 加入 Superpowers 的子 Agent 协议 + 计划格式 + 波次执行。
> 预算：<4000 字符。

## 核心循环

DISCUSS → PLAN → EXECUTE → VERIFY（每阶段）

## 启动序列（7 步）

ConfigLoad → StateRestore → MemoryLoad → PermissionCheck
→ BlockerCheck → BriefOwner → AutoAdvance

## 结束序列（6 步）

StateSave → HandoffSave → MemoryUpdate → FinanceUpdate
→ CompactCheck → BriefOwner

## 计划格式（来自 Superpowers writing-plans）

计划中的每个任务必须：
- 预估时间 2-5 分钟
- 指定确切文件路径
- 给出完整代码示例（禁止占位符/TODO/待定）
- 定义验证标准（怎么证明做完了）

## 子 Agent 驱动执行（来自 Superpowers）

复杂任务不自己做，派子 Agent：

```
1. 拆任务为独立块
2. 每块派一个新鲜 Agent（不带历史包袱）
3. Agent 完成后报告 4 种状态之一：
   - DONE（完成）
   - DONE_WITH_CONCERNS（完成但有顾虑）
   - NEEDS_CONTEXT（缺信息）
   - BLOCKED（被卡住）
4. 两阶段审查：先查是否符合需求，再查代码质量
```

独立任务可以并行派多个 Agent。

## 波次执行（来自 SuperClaude）

```
Wave 1: 所有无依赖的任务并行
  ↓ 检查点：全部完成？
Wave 2: 依赖 Wave 1 的任务并行
  ↓ 检查点：全部完成？
Wave 3: ...
```

## Gate 确认点

读 config.json 的 gates。gate=true 时等老板确认。

## 偏差处理

L1 自动修 → L2 修+记录 → L3 暂停汇报 → L4 回到 DISCUSS

## 上下文压缩

超 50% 时生成结构化摘要写入 HANDOFF.json。
保留最近 4 条消息 + 摘要。

## 任务路由

| 触发词 | 技能 | 产出 |
|--------|------|------|
| 调研/分析 | market-research | research/ |
| 做/开发 | build-product | products/ |
| 写/文案 | write-content | content/ |
| 看效果 | visual-verify | screenshots/ |
| 帮我在XX上 | operate-browser | 浏览器 |
| 用户说 | analyze-feedback | ops/ |
