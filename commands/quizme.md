---
description: "Red-team the specification with Socratic questions to expose edge cases and logical gaps before planning. Use after specify; don't use to resolve known ambiguities (use speckit.clarify)."
---

# Quizme — Spec Red Team

`__SPECKIT_COMMAND_CLARIFY__` resolves ambiguities the spec already admits.
Quizme hunts the ones it doesn't: challenge the logic before planning makes
them expensive.

## User Input

```text
$ARGUMENTS
```

Optional: a feature name, spec path, or a focus area ("payments", "auth").

## Steps

1. **Load the spec** (current feature via
   `.specify/scripts/bash/check-prerequisites.sh --json --paths-only`, or the
   path given). Read the constitution too, if present.
2. **Attack it from these angles**, skipping any that clearly don't apply:
   - Boundaries: empty, zero, maximum, duplicate, concurrent, out-of-order
   - Failure: dependency down, partial success, retry, timeout, rollback
   - Actors: who is *not* allowed, permission changes mid-flow, audit trail
   - Data: retention, deletion, migration of existing records, privacy
   - Scale: 10x users/data — which requirement breaks first?
   - Contradictions: requirements that cannot both hold; success criteria
     that cannot be measured as written
3. **Ask, don't lecture.** Present at most 7 questions, ordered by the cost of
   discovering the answer late. Each question: the scenario in one sentence,
   why the current spec doesn't answer it (quote the gap), and 2–3 candidate
   answers with their trade-off. Wait for the user's answers — do not answer
   your own questions unless the user says "you decide", in which case pick
   the safest option and record the rationale.
4. **Record outcomes**: with the user's approval, fold each answer into
   `spec.md` as an explicit requirement or edge case (never as a chat-only
   decision), then suggest `__SPECKIT_COMMAND_PLAN__` or another quizme round.

## Rules

- Questions must be answerable from the spec's domain, not generic
  "have you considered security?" filler. Every question names a concrete
  scenario in *this* feature.
- Do not edit the spec before the user answers.
