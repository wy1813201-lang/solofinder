#!/bin/bash
# SoloFinder session-start hook
# Inspired by Superpowers' session-start pattern
# Injects the core operating rules at every session start

PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"

# Read the meta-skill that tells Claude how to behave as a co-founder
CORE_SKILL=$(cat "$PLUGIN_ROOT/skills/solofinder-core/SKILL.md" 2>/dev/null || echo "")

# Read .planning/STATE.md if it exists in the working directory
STATE=""
if [ -f ".planning/STATE.md" ]; then
  STATE=$(head -50 ".planning/STATE.md" 2>/dev/null || echo "")
fi

# Read .planning/HANDOFF.json if it exists
HANDOFF=""
if [ -f ".planning/HANDOFF.json" ]; then
  HANDOFF=$(cat ".planning/HANDOFF.json" 2>/dev/null || echo "")
fi

# Build the context injection
CONTEXT="$CORE_SKILL"

if [ -n "$STATE" ]; then
  CONTEXT="$CONTEXT

---
## Current Project State (from .planning/STATE.md)
$STATE"
fi

if [ -n "$HANDOFF" ]; then
  CONTEXT="$CONTEXT

---
## Last Session Handoff
$HANDOFF"
fi

# Output for Claude Code hook system
cat <<EOF
{
  "hookSpecificOutput": {
    "additionalContext": $(echo "$CONTEXT" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))' 2>/dev/null || echo '""')
  }
}
EOF
