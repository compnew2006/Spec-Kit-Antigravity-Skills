# Migrating from v1.x to v2.0.0

v1.x existed because Spec Kit didn't support Antigravity. It does now
(native `agy` integration), so v2 stops copying core commands and ships
only the QA/lifecycle layer as an official Spec Kit extension.

## What changed and why

| v1.x (Jan 2026) | v2.0.0 | Why |
| :--- | :--- | :--- |
| `.agent/skills/`, `.agent/workflows/` | `.agents/skills/` (installed by Spec Kit) | Antigravity 2.0 layout; `.agent/` is legacy |
| `@speckit.specify`, `/02-speckit.specify` | `/speckit-specify` | Skills are invoked with hyphens now |
| Copied core commands + bash scripts | Upstream `specify init --integration agy` | Core updates with Spec Kit, never goes stale here |
| Numbered workflow files (`00`–`11`) | Spec Kit workflows (`agy-qa-cycle`) + skills | IDE workflow files are superseded by skills/workflows |
| `speckit.taskstoissues` skill | Upstream `github` extension | GitHub moved it there: `specify extension add github` |
| No license | MIT | It was missing; now explicit |

## Command mapping

Core commands (now upstream, same names with hyphens):
`speckit.constitution|specify|clarify|plan|tasks|analyze|checklist|implement`
→ `/speckit-constitution`, `/speckit-specify`, … plus the new upstream
`/speckit-converge`.

This repo's own skills:

| v1.x | v2.0.0 |
| :--- | :--- |
| `@speckit.checker` / `/08-speckit.checker` | `/speckit-agy-checker` |
| `@speckit.tester` / `/09-speckit.tester` | `/speckit-agy-tester` |
| `@speckit.reviewer` / `/10-speckit.reviewer` | `/speckit-agy-reviewer` |
| `@speckit.validate` / `/11-speckit.validate` | `/speckit-agy-validate` |
| `@speckit.quizme` / `/util-speckit.quizme` | `/speckit-agy-quizme` |
| `@speckit.status` / `/util-speckit.status` | `/speckit-agy-status` |
| `@speckit.diff` / `/util-speckit.diff` | `/speckit-agy-diff` |
| `@speckit.migrate` / `/util-speckit.migrate` | `/speckit-agy-migrate` |
| `/00-speckit.all`, `/speckit.prepare` | Upstream `speckit` workflow + `agy-qa-cycle` workflow in this repo |

## Upgrade steps for an existing project

1. Delete the old `.agent/` folder (your `specs/` and `.specify/memory/`
   stay untouched).
2. Run `./install.sh` from this repo inside your project — it installs the
   native `agy` integration, this extension, and the SDD rule.
3. Open the project in Antigravity (CLI v1.0.0+ / IDE v2.0.0+) and use the
   hyphenated commands above.

The complete v1.1.0 tree remains available at the `v1.1.0` git tag.
