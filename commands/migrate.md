---
description: "Reverse-engineer an existing codebase into spec.md, plan.md, and tasks.md so it can enter the Spec Kit workflow. Use once when adopting Spec Kit on a legacy project; don't use for new features (use speckit.specify)."
---

# Migrate — Legacy Codebase Onboarding

Bring an existing project into Spec-Driven Development by documenting what the
code *actually does* today — the baseline every future spec diffs against.

## User Input

```text
$ARGUMENTS
```

Optional: a scope (a module or directory) and a feature name. Empty means the
whole repository as one baseline feature.

## Steps

1. **Confirm prerequisites**: `.specify/` exists (otherwise tell the user to
   run `specify init --integration agy` first) and no baseline feature with
   the same name already exists under `specs/`. Never overwrite an existing
   spec — offer a new name instead.
2. **Survey the code**: entry points, routes/handlers, data models and
   schema, external integrations, auth model, background jobs, config and
   environment variables (names only, never values), and the test suite's
   coverage of each area. Prefer reading manifests, schemas, and tests over
   guessing from filenames.
3. **Write `specs/<NNN>-<name>/spec.md`** from the project template
   (`.specify/templates/spec-template.md`): user stories and `FR-###`
   requirements describing observed behaviour. Mark every requirement you
   inferred rather than verified with `[INFERRED — verify]`. Behaviour that
   looks like a bug goes in an "Observed quirks" section, not silently into
   requirements.
4. **Write `plan.md`** from the plan template: the stack as-is, architecture,
   data model, and the constitution-relevant constraints the code already
   follows. This documents reality; it does not propose a rewrite.
5. **Write `tasks.md`** only for the gaps: untested critical paths,
   `[INFERRED]` items to verify, and quirks awaiting a keep-or-fix decision.
   Implemented behaviour gets no tasks — the baseline is done by definition.
6. **Report**: files created, requirement count, inferred count, quirk count,
   and the suggested next step (run `/speckit-agy-quizme` on the baseline,
   then `__SPECKIT_COMMAND_SPECIFY__` for the first real change).

## Rules

- Read the code before writing about it; every requirement traces to a file.
- No code changes in this command. Migration is documentation, not refactoring.
- Secrets: reference environment variable names only; never copy values,
  tokens, or credentials into artifacts.
