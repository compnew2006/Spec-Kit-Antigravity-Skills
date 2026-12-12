---
description: "Verify the implementation against spec.md requirement by requirement, with evidence per requirement. Use after implement; don't use for code-style review (use speckit.agy.reviewer)."
---

# Validate — Spec Compliance

Answer one question: **"Did we build the right thing?"** Every requirement in
the spec gets a verdict backed by evidence from the code or a test run.

## User Input

```text
$ARGUMENTS
```

Optional: a feature name or spec path. Empty means the current feature.

## Steps

1. **Resolve the feature** with
   `.specify/scripts/bash/check-prerequisites.sh --json --paths-only`
   (fall back to the newest `specs/*/spec.md` and say which you picked).
   Read `spec.md`, and `plan.md` / `tasks.md` when present.
2. **Extract requirements**: every `FR-###`, user story acceptance scenario,
   and measurable success criterion. Keep their IDs verbatim.
3. **Verify each requirement** against the implementation:
   - Find the code that implements it (`file:line`).
   - Find the test that proves it, or run the narrowest relevant test.
   - Verdict per requirement: `MET` (code + evidence), `PARTIAL` (code exists,
     behaviour incomplete — say what is missing), `MISSING` (no code found),
     `UNVERIFIABLE` (cannot be checked from here — say why).
   A requirement is never `MET` on the strength of a comment, a task checkbox,
   or the implementer's claim.
4. **Report**: coverage summary (`x/y MET`), a table of
   requirement | verdict | evidence, then the gap list ordered by severity.
   For each gap, propose the follow-up: a new task for
   `__SPECKIT_COMMAND_CONVERGE__`, a spec edit via
   `__SPECKIT_COMMAND_SPECIFY__`, or a clarification via
   `__SPECKIT_COMMAND_CLARIFY__`.
5. **Save** to `specs/<feature>/reports/validate.md`; overwrite the previous
   validate report.

## Rules

- Read-only: do not implement missing requirements here.
- Distinguish "spec is wrong" from "code is wrong" — if the implementation
  deliberately diverges and the spec is stale, flag the spec for update
  instead of failing the code silently.
- Quote requirement text briefly; do not paste the whole spec into the report.
