---
name: sf-init
description: "Initialize a new SoloFinder project. Creates .planning/ directory with PROJECT.md, STATE.md, ROADMAP.md, config.json, and playbooks."
allowed-tools:
  - Write
  - Bash
  - Read
  - AskUserQuestion
---

# /sf-init — Initialize SoloFinder Project

## What This Does

Creates the complete one-person company workspace in the current directory.

## Steps

1. Ask the owner 3 questions in Chinese:
   - "你想做什么产品？（一句话描述）"
   - "你最熟悉什么行业？（电商/教育/自媒体/其他）"
   - "你每月能投入多少预算？（¥500以下/¥500-1500/¥1500以上）"

2. Based on answers, generate:
   - `.planning/PROJECT.md` — project vision and constraints
   - `.planning/STATE.md` — initial state (PHASE-0)
   - `.planning/ROADMAP.md` — phased roadmap
   - `.planning/config.json` — behavior configuration
   - `.planning/MEMORY.md` — empty memory file
   - `.planning/HANDOFF.json` — empty handoff file
   - `ops/finance.md` — financial tracker
   - `CLAUDE.md` — project-level instructions

3. Report to owner:
   "项目初始化完成！说'继续'我就开始工作。"
