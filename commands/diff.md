---
description: "Compare two versions of a spec, plan, or tasks file and explain what changed and what it affects. Use after editing artifacts; don't use for code diffs (use git)."
---

# Diff — Artifact Comparison

"Refine, don't rewind": when an artifact changes, show what changed and what
downstream work it invalidates.

## User Input

```text
$ARGUMENTS
```

A file path, optionally with two refs (`specs/003-auth/spec.md HEAD~3..HEAD`).
Empty means: every modified file under `specs/` in the working tree.

## Steps

1. **Get the raw diff** with git (`git diff -- <path>`, or the given range).
   If the file is untracked or has no diff, say so and stop.
2. **Classify each change** semantically, not line by line:
   - Requirement added / removed / reworded (keep `FR-###` IDs visible)
   - Scope change (new actor, new integration, dropped edge case)
   - Decision change in `plan.md` (stack, architecture, data model)
   - Task change (added, removed, reordered, checkbox flips don't count)
   - Editorial only (formatting, typos) — collapse into one line
3. **Impact analysis**: for every non-editorial change, name what it affects
   downstream — plan sections, tasks, contracts, tests, already-implemented
   code — and whether `__SPECKIT_COMMAND_ANALYZE__` or
   `__SPECKIT_COMMAND_CONVERGE__` should run next.
4. **Report**: summary first (N requirements added, M removed, K reworded),
   then the classified changes, then the impact list. Quote only the changed
   requirement text, briefly.

## Rules

- Read-only: never edit artifacts or code here.
- A reworded requirement whose meaning changed is a scope change, not
  editorial — when unsure, classify up and say why.
