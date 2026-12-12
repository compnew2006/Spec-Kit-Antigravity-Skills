#!/usr/bin/env bash
# Smoke test: initialize a throwaway project with the native agy integration,
# install this extension from the local checkout, and verify every skill
# lands in .agents/skills/ with valid frontmatter.
#
# Usage: tests/smoke.sh [path-to-specify-binary]
set -euo pipefail

SPECIFY="${1:-specify}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

cd "$TMP"
git init -q
"$SPECIFY" init . --here --force --non-interactive \
  --integration agy --script sh --ignore-agent-tools >/dev/null
"$SPECIFY" extension add --dev "$REPO_ROOT" --force >/dev/null

fail=0
for skill in speckit-constitution speckit-specify speckit-clarify speckit-plan \
             speckit-tasks speckit-analyze speckit-checklist speckit-implement \
             speckit-converge \
             speckit-agy-checker speckit-agy-tester speckit-agy-reviewer \
             speckit-agy-validate speckit-agy-quizme speckit-agy-status \
             speckit-agy-diff speckit-agy-migrate; do
  f=".agents/skills/$skill/SKILL.md"
  if [ ! -f "$f" ]; then
    echo "MISSING  $f"; fail=1; continue
  fi
  head -1 "$f" | grep -qx -- '---' || { echo "BAD FRONTMATTER  $f"; fail=1; }
  grep -q '^description:' "$f" || { echo "NO DESCRIPTION  $f"; fail=1; }
  lines=$(wc -l < "$f")
  [ "$lines" -le 500 ] || { echo "TOO LONG ($lines lines)  $f"; fail=1; }
  echo "ok       $skill"
done

# The extension must be registered and enabled.
# (Capture first: grep -q closing the pipe early would SIGPIPE specify
# and pipefail would report a false failure.)
ext_list="$("$SPECIFY" extension list)"
case "$ext_list" in
  *"Antigravity QA Layer"*"Status: Enabled"*) echo "ok       extension registered + enabled" ;;
  *) echo "extension not listed/enabled"; fail=1 ;;
esac

# Workflow definition must parse.
"$SPECIFY" workflow add "$REPO_ROOT/workflows/agy-qa-cycle/workflow.yml" >/dev/null \
  || { echo "workflow add failed"; fail=1; }

if [ "$fail" -eq 0 ]; then
  echo "SMOKE TEST PASSED"
else
  echo "SMOKE TEST FAILED"
  exit 1
fi
