---
description: "Run the project's static checks (build, lint, types, security) and aggregate the results with evidence. Use after implementing; don't use to run the test suite (use speckit.agy.tester)."
---

# Checker — Static Analysis

Answer one question: **"Is the code compliant?"** Run every static check the
project already defines, report what actually ran, and never invent a result.

## User Input

```text
$ARGUMENTS
```

Optional: a scope (paths or a feature name). Empty means the whole project.

## Steps

1. **Resolve commands**, in this order, and stop at the first source that
   yields commands:
   - `.specify/extensions/agy/agy-config.yml` → `commands.check` (if non-empty)
   - `package.json` scripts: `build`, `lint`, `typecheck` / `check`
   - `Makefile` targets: `build`, `lint`, `vet`, `check`
   - Language defaults when the manifest exists: `go vet ./...` (go.mod),
     `cargo check` + `cargo clippy` (Cargo.toml),
     `python -m compileall` + configured linter (pyproject.toml)
   - Security audit only if the project already wires one
     (`npm audit`, `govulncheck`, `pip-audit`, `cargo audit` in CI or scripts).
     Do not install new tools without asking.
2. **Run each command** exactly as defined. Capture exit code and the tail of
   the output. A command that is missing or not configured is reported as
   `SKIPPED (not configured)` — never as passed.
3. **Classify findings** by severity: `critical` (build broken, security),
   `high` (type errors), `medium` (lint errors), `low` (warnings).
   Quote `file:line` for every finding you list.
4. **Report** a table: check | command | result | findings. Then the verdict:
   `PASS` only if every configured check exited 0; otherwise `FAIL` with the
   first failing command and its output tail.
5. **Save** the report to `specs/<feature>/reports/checker.md` when a feature
   directory is resolvable via
   `.specify/scripts/bash/check-prerequisites.sh --json --paths-only`
   (or the `reports.directory` config value); otherwise print it only.
   Overwrite the previous checker report — it is a snapshot, not a log.

## Rules

- Read-only: never auto-fix, never edit code in this command. Suggest the fix
  command (e.g. `npm run lint -- --fix`) and let the user run it.
- Evidence over opinion: every claim in the report traces to a command output.
- If no checks are configured anywhere, say so plainly and propose the
  smallest set to add to `agy-config.yml` — do not pretend coverage exists.
