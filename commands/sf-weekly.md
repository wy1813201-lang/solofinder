---
name: sf-weekly
description: "Generate weekly review: metrics, accomplishments, next week plan, and owner decisions needed."
allowed-tools:
  - Read
  - Write
---

# /sf-weekly — Weekly Review

## What This Does

Generates a weekly review report from project data.

## Behavior

1. Read STATE.md, finance.md, content logs
2. Summarize: what was done, key metrics, issues found
3. Plan: next week's priorities
4. Ask: decisions needed from owner
5. Save to `ops/weekly/YYYY-WNN.md`
