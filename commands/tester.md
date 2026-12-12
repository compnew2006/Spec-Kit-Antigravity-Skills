---
description: "Run the project's test suite, measure coverage when configured, and report pass/fail with evidence. Use to verify behaviour; don't use for lint or type checks (use speckit.agy.checker)."
---

# Tester — Test Execution

Answer one question: **"Does it work?"** Run the real test suite and report
the real numbers.

## User Input

```text
$ARGUMENTS
```

Optional: a test filter, path, or feature name. Empty means the full suite.

## Steps

1. **Resolve the test command**, in this order:
   - `.specify/extensions/agy/agy-config.yml` → `commands.test` (if set)
   - `package.json` → `scripts.test`
   - `Makefile` → `test` target
   - Manifest defaults: `go test ./...`, `cargo test`, `pytest`,
     `dotnet test`, `mvn test` / `gradle test`
   If none exists, stop and report `NO TEST SUITE CONFIGURED` with the
   smallest way to add one. Never write tests in this command.
2. **Run it** with the user's filter appended only when the runner supports
   one and the user supplied it. Capture exit code and full summary output.
3. **Coverage**: run `commands.coverage` from the config, or the project's
   coverage script/target if one exists. Report the percentage exactly as
   printed, per package/module when available. If coverage is not configured,
   write `coverage: not configured` — never estimate it.
4. **Report**: command run, exit code, passed / failed / skipped counts,
   duration, coverage, and for each failure the test name plus the first
   assertion/error line with `file:line`. Verdict `PASS` only on exit code 0
   with zero failures; a suite that collected zero tests is `FAIL (no tests ran)`.
5. **Save** to `specs/<feature>/reports/tester.md` when a feature directory is
   resolvable via
   `.specify/scripts/bash/check-prerequisites.sh --json --paths-only`
   (or `reports.directory` config); otherwise print only. Overwrite the
   previous tester report.

## Rules

- Read-only: do not fix failing tests or code here. Point at the failure and
  suggest `__SPECKIT_COMMAND_IMPLEMENT__` or a manual fix.
- Flaky suspicion: if a test fails, you may re-run that single test once and
  report both outcomes; never silently retry until green.
- Quote numbers from the runner output only — no rounding up, no guessing.
