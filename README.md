# Spec-Kit Antigravity Skills — the QA Layer

> **v2.0.0 — rebuilt from scratch.**
> Spec Kit now supports Google Antigravity natively, so this project no
> longer copies the core commands. It is now an official
> [Spec Kit extension](https://github.com/github/spec-kit/blob/main/docs/extensions/overview.md)
> that adds the QA and lifecycle skills Antigravity users were missing,
> on top of the upstream `agy` integration.

When this repo started (January 2026), Spec Kit had no Antigravity support,
so it shipped hand-adapted copies of every command under `.agent/`. That
world is gone:

- **Spec Kit 1.5.0** (2026-12-09) ships a native Antigravity integration,
  key `agy`: `specify init --integration agy` installs core skills as
  `.agents/skills/speckit-<command>/SKILL.md`, invoked `/speckit-specify`,
  `/speckit-plan`, … — including the newer `/speckit-converge`.
- **Antigravity 2.0 / CLI 1.0+** reads workspace skills from
  `.agents/skills/<name>/SKILL.md` and rules from `.agents/rules/*.md`
  (the old `.agent/` layout is legacy).

Copying upstream commands again would just go stale. What upstream does
*not* ship is the quality layer this repo invented — so v2 keeps exactly
that, rebuilt as a proper extension that installs with one command and
updates with Spec Kit instead of against it.

## What's inside

Eight skills, invoked in Antigravity chat with hyphens:

| Skill | Question it answers | When |
| :--- | :--- | :--- |
| `/speckit-agy-checker` | Is the code compliant? | After implement — build, lint, types, security |
| `/speckit-agy-tester` | Does it work? | Test suite + coverage, real numbers only |
| `/speckit-agy-reviewer` | Is it written well? | Senior-peer review of the diff, severity + evidence |
| `/speckit-agy-validate` | Did we build the right thing? | Requirement-by-requirement verdict vs `spec.md` |
| `/speckit-agy-quizme` | What did we miss? | Red-team the spec before planning |
| `/speckit-agy-status` | Where does everything stand? | Dashboard of all `specs/` features |
| `/speckit-agy-diff` | What changed, what breaks? | Semantic diff of spec/plan/tasks + impact |
| `/speckit-agy-migrate` | How do we adopt SDD on legacy code? | Reverse-engineer a baseline spec/plan |

Plus:

- **`antigravity/rules/speckit-sdd.md`** — a `model_decision` Antigravity
  rule that keeps the agent in the SDD workflow order.
- **`workflows/agy-qa-cycle/`** — a Spec Kit workflow running
  checker → tester → reviewer → validate behind a review gate.
- **An `after_implement` hook** that offers the checker right after
  `/speckit-implement`.
- **Optional config** (`.specify/extensions/agy/agy-config.yml`) to pin your
  check/test/coverage commands; otherwise the skills auto-detect them from
  `package.json`, `Makefile`, `go.mod`, `Cargo.toml`, `pyproject.toml`, …

Every QA skill is evidence-based: it runs the project's own commands,
quotes `file:line`, reports `SKIPPED` instead of inventing a pass, and is
read-only — fixing stays with `/speckit-implement` and you.

## Install

Requirements: Python 3.11+, [uv](https://docs.astral.sh/uv/), git, and
Antigravity CLI v1.0.0+ or Antigravity IDE v2.0.0+.

**One command** (new or existing project):

```bash
git clone https://github.com/compnew2006/Spec-Kit-Antigravity-Skills
cd your-project
/path/to/Spec-Kit-Antigravity-Skills/install.sh        # or install.ps1 on Windows
```

**Or manually:**

```bash
uv tool install specify-cli
specify init my-project --integration agy     # core Spec Kit skills
cd my-project
specify extension add agy --from https://github.com/compnew2006/Spec-Kit-Antigravity-Skills/archive/refs/heads/main.zip
mkdir -p .agents/rules   # then copy antigravity/rules/speckit-sdd.md into it
```

Already have a Spec Kit project? `specify integration install agy`, then the
`extension add` line above.

**Or via this repo's own catalog** — add it once as a trusted source, then
install and update by name:

```bash
specify extension catalog add \
  --name "noiemany" \
  --priority 2 \
  --install-allowed \
  --description "Antigravity QA Layer for Spec Kit" \
  https://raw.githubusercontent.com/compnew2006/Spec-Kit-Antigravity-Skills/main/catalog.json

specify extension search agy   # discoverable
specify extension add agy      # install by name
```

## The full pipeline

```text
/speckit-constitution → /speckit-specify → /speckit-clarify → /speckit-agy-quizme
  → /speckit-plan → /speckit-tasks → /speckit-analyze → /speckit-implement
  → /speckit-agy-checker → /speckit-agy-tester → /speckit-agy-reviewer
  → /speckit-agy-validate → /speckit-converge
```

Core commands come from upstream Spec Kit and update with
`specify self upgrade`; this extension only adds the `agy` layer, so the two
never fight over the same files.

## Migrating from v1.x

See [MIGRATION.md](MIGRATION.md) — old `.agent/` layout, dotted names
(`@speckit.specify`), and numbered workflows (`/02-speckit.specify`) map to
the new names there. The v1.1.0 tree is preserved at the
[`v1.1.0` tag](https://github.com/compnew2006/Spec-Kit-Antigravity-Skills/tree/v1.1.0).

## Development

```bash
bash tests/smoke.sh   # init a throwaway agy project, install, verify skills
```

CI runs the same smoke test against the pinned Specify CLI release.

## License

MIT — see [LICENSE](LICENSE). Core Spec Kit © GitHub, MIT.
Not affiliated with Google or GitHub.
