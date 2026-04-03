---
name: sf-next
description: "Auto-detect current state and advance to the next logical step. The main command for daily work."
allowed-tools:
  - Read
  - Write
  - Bash
  - Agent
  - WebSearch
  - Glob
  - Grep
---

# /sf-next — Auto-Advance to Next Step

## What This Does

Reads .planning/STATE.md, determines what to do next, and does it.

## Routing Logic

```
No .planning/ directory     → run /sf-init
PHASE-0 incomplete          → complete setup tasks
No CONTEXT.md for phase     → start DISCUSS
No PLAN.md for phase        → start PLAN
Plans without SUMMARY.md    → start EXECUTE
All summaries exist         → start VERIFY
Phase complete              → advance to next phase
All phases complete         → celebrate and suggest next milestone
```

## Behavior

- Never ask "what should I do?" — always auto-detect and act.
- Brief the owner before starting work.
- Follow the 4-step cycle: DISCUSS → PLAN → EXECUTE → VERIFY.
