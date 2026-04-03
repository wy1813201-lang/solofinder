---
name: sf-status
description: "Show current project status: phase, progress, finances, blockers."
allowed-tools:
  - Read
---

# /sf-status — Project Status Dashboard

## What This Does

Reads all state files and presents a clear status report in Chinese.

## Output Format

```
═══════════════════════════════════
  SoloFinder 项目状态
═══════════════════════════════════

📍 当前阶段：PHASE-X [名称]
📊 进度：████████░░ XX%
💰 本月收入：¥XXX | 支出：¥XXX
👥 付费用户：X 人

📋 当前任务：
  ✅ 已完成任务 1
  🔄 进行中任务 2
  ⬜ 待办任务 3

🚫 阻塞项：
  等老板确认 XXX

📅 下一步：XXX
═══════════════════════════════════
```
