---
description: "Review the current diff like a senior peer: correctness, security, performance, maintainability, with severity and file:line evidence. Use before merging; don't use to check spec compliance (use speckit.agy.validate)."
---

# Reviewer — Code Review

Answer one question: **"Is the code written well?"** Review the change, not
the whole codebase, and challenge it before praising it.

## User Input

```text
$ARGUMENTS
```

Optional: a ref range (`main..HEAD`), a PR number, or paths. Empty means the
working tree plus staged changes (`git diff HEAD`); if that is empty, review
the last commit and say so.

## Steps

1. **Get the diff** and the list of changed files. Read the full diff; for
   any hunk you cannot judge in isolation, read the surrounding function.
   Read `.specify/memory/constitution.md` if it exists — constitution
   violations are findings, not opinions.
2. **Review in this order** and stop expanding scope once a category is clean:
   - Correctness: logic errors, edge cases, error handling, race conditions
   - Security: injection, authz gaps, secrets in code, unsafe deserialization
   - Data: migrations without rollback, destructive operations, N+1 queries
   - Performance: only with a concrete hot path, never speculative
   - Maintainability: naming, duplication, dead code, missing tests for new logic
3. **Label every finding**: severity (`critical|high|medium|low`), confidence
   (`confirmed` = you can point at the failing path, `likely`, `speculative`),
   `file:line`, what breaks, and the smallest fix. Respect
   `review.min_severity` in `.specify/extensions/agy/agy-config.yml`.
4. **Verdict first**: `APPROVE`, `APPROVE WITH NITS`, or `REQUEST CHANGES`,
   then findings grouped by severity, then what you verified as good.
   No finding without evidence; no praise without a specific reason.
5. **Save** to `specs/<feature>/reports/reviewer.md` when a feature directory
   is resolvable; otherwise print only.

## Rules

- Read-only: never edit code in this command.
- Style preferences the project does not enforce are `low` at most — do not
  block on taste.
- If the diff is too large to review honestly (>~1500 changed lines), say so,
  review by file group, and list what you did not cover.
