# Changelog

## 2.0.0 — 2026-12-12

Rebuilt from scratch. Spec Kit now supports Antigravity natively
(`agy` integration, skills in `.agents/skills/`), so the hand-copied core
commands, numbered workflows, and duplicated bash scripts are gone.

### Added
- Official Spec Kit extension (`extension.yml`, id `agy`) with 8 skills:
  checker, tester, reviewer, validate, quizme, status, diff, migrate —
  rewritten evidence-based and read-only, with negative triggers.
- `after_implement` hook offering the checker.
- Optional config (`.specify/extensions/agy/agy-config.yml`) for
  check/test/coverage command overrides.
- Antigravity `model_decision` rule (`antigravity/rules/speckit-sdd.md`).
- `agy-qa-cycle` Spec Kit workflow (checker → tester → reviewer → validate).
- `install.sh` / `install.ps1`, smoke test, and CI pinned to Specify CLI 1.5.0.
- MIT LICENSE (previously missing), MIGRATION.md, CONTRIBUTING.md.

### Removed
- `.agent/`-era copied core skills, workflows, and scripts (preserved at
  the `v1.1.0` tag). `taskstoissues` now lives in upstream's `github`
  extension.

### Tested
- Specify CLI 1.5.0, `specify init --integration agy` + extension install
  verified end-to-end by `tests/smoke.sh`.

## 1.1.0 — 2026-01-24

Legacy `.agent/` layout: 17 skills, 18 workflows, shared bash core.
See the `v1.1.0` tag.
