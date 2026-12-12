---
description: "Show a dashboard of every feature under specs/: phase, task completion, and blockers. Use for a progress overview; don't use to modify anything."
---

# Status — Feature Dashboard

One glance at where every feature stands. Read-only, derived from the
artifacts themselves — never from memory of earlier sessions.

## User Input

```text
$ARGUMENTS
```

Optional: a feature name to zoom into. Empty means all features.

## Steps

1. **Scan `specs/*/`**. For each feature directory, detect the phase from
   which artifacts exist:
   `spec.md` → Specified · `plan.md` → Planned · `tasks.md` → Tasked ·
   implementation evidence (checked tasks) → Implementing ·
   all tasks checked → Implemented.
   Note `checklists/`, `research.md`, `data-model.md`, `contracts/` when present.
2. **Count tasks** in `tasks.md`: total, checked (`- [x]`), unchecked.
   Completion = checked / total. A feature with no `tasks.md` shows `—`,
   not 0%.
3. **Surface blockers**: `[NEEDS CLARIFICATION]` markers in `spec.md`,
   unchecked tasks whose text says blocked/waiting, and QA reports under
   `reports/` whose verdict is `FAIL` or `REQUEST CHANGES` (read the verdict
   line, don't re-run anything).
4. **Report** a table: feature | phase | tasks | % | blockers. Then one line
   per feature naming the single next command that moves it forward
   (e.g. "003-auth → `/speckit-plan`"). Sort by feature number.

## Rules

- Strictly read-only: no file writes, no git operations.
- If `specs/` does not exist, say the project has no Spec Kit features yet and
  point to `__SPECKIT_COMMAND_SPECIFY__`.
- Percentages come from counting checkboxes in the file, nothing else.
