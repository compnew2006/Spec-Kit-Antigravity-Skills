# Contributing

This repo is a Spec Kit extension, not a fork of Spec Kit. Core commands
belong upstream at [github/spec-kit](https://github.com/github/spec-kit);
this repo only adds the Antigravity QA/lifecycle layer (`speckit.agy.*`).

## Ground rules

- **No copied upstream content.** If a skill duplicates a core command, it
  doesn't belong here.
- **Evidence-based skills.** A QA skill runs the project's own commands and
  quotes output; it never invents a pass, a coverage number, or a finding
  without `file:line`.
- **Read-only by default.** Checker/tester/reviewer/validate/status/diff
  never edit code. Fixes go through `/speckit-implement` or the user.
- **Descriptions carry negative triggers** ("don't use for X, use Y") so
  Antigravity routes to the right skill.
- Keep each `commands/*.md` under 500 lines (Antigravity skill budget).

## Test before you push

```bash
bash tests/smoke.sh
```

It initializes a throwaway project with the native `agy` integration,
installs this extension from your checkout, and verifies every skill.
CI runs the same test against the pinned Specify CLI release; when bumping
the pin, update `extension.yml`, `CHANGELOG.md`, and `.github/workflows/ci.yml`
together.
