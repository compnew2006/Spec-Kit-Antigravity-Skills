---
trigger: model_decision
description: "Apply when working in a Spec Kit project (a .specify/ directory or specs/ folder exists): spec-driven workflow order, artifact discipline, and the Antigravity QA layer commands."
---

# Spec-Driven Development in Antigravity

This project uses [Spec Kit](https://github.com/github/spec-kit) with the
native Antigravity (`agy`) integration. Skills live in `.agents/skills/` and
are invoked with hyphens: `/speckit-specify`, `/speckit-plan`, …

## Workflow order

1. `/speckit-constitution` — project principles (once, then rarely)
2. `/speckit-specify` — what and why, no tech stack
3. `/speckit-clarify` and `/speckit-agy-quizme` — resolve and red-team gaps
4. `/speckit-plan` — how, with the chosen stack
5. `/speckit-tasks` — atomic, independently verifiable tasks
6. `/speckit-analyze` — cross-artifact consistency before coding
7. `/speckit-implement` — build task by task
8. QA layer, in order: `/speckit-agy-checker` → `/speckit-agy-tester` →
   `/speckit-agy-reviewer` → `/speckit-agy-validate`
9. `/speckit-converge` — append whatever remains as tasks

## Artifact discipline

- The spec is the source of truth. When requirements change, edit
  `specs/<feature>/spec.md` first, then re-derive plan and tasks — never let
  code drift ahead of the spec silently.
- Do not skip phases to "save time"; ambiguity caught in clarify/quizme is
  orders of magnitude cheaper than ambiguity caught in review.
- A task is done when its verification passes, not when the code compiles.
  Quote command output as evidence; never claim tests pass without running them.
- Keep `.specify/memory/constitution.md` authoritative: if a change violates
  it, stop and surface the conflict instead of working around it.
- QA reports live in `specs/<feature>/reports/` and are snapshots —
  overwrite, don't append.
