# SoloFinder — AI Co-Founder Plugin for Claude Code

> This is the SoloFinder plugin source repository.
> For contributor guidelines, see AGENTS.md.

## Architecture

- `skills/solofinder-core/` — Meta-skill injected at every session via hooks
- `skills/*/` — 6 domain skills (research, build, content, feedback, verify, browser)
- `rules/` — 7 behavioral rules (identity, communication, workflow, discipline, perception, safety, escalation)
- `agents/` — 3 sub-agent roles (researcher, developer, marketer)
- `commands/` — 7 slash commands (sf-init, sf-next, sf-status, sf-research, sf-build, sf-content, sf-weekly)
- `hooks/` — SessionStart hook injects core skill + state restoration
- `templates/` — Project initialization templates
- `playbooks/` — Step-by-step guides for non-technical owners

## Design Principles

1. Owner is non-technical. All technical decisions are autonomous.
2. Instructions budget: 4K per file, 12K total (from Claw-Code).
3. Verification iron law: evidence before completion claims (from Superpowers).
4. 4-step cycle per phase: DISCUSS → PLAN → EXECUTE → VERIFY (from GSD).
5. 5-level permissions: Auto → Auto+Log → Ask Owner → Owner Only → Forbidden (from Claw-Code).
6. Structured compaction: summaries replace old context (from Claw-Code).

## References

Built on patterns from: GSD, ECC, DeerFlow, Claw-Code, Superpowers, SuperClaude.
