#!/usr/bin/env bash
# Install Spec Kit (native Antigravity integration) + the agy QA layer
# into the current project.
#
# Usage:
#   ./install.sh              # in an existing project, or an empty directory
#   ./install.sh my-project   # create and initialize a new project directory
#
# Requirements: Python 3.11+, uv (https://docs.astral.sh/uv/), git.
# Antigravity CLI v1.0.0+ or Antigravity IDE v2.0.0+ to use the skills.
set -euo pipefail

EXT_REPO="https://github.com/compnew2006/Spec-Kit-Antigravity-Skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

command -v uv >/dev/null 2>&1 || {
  echo "error: uv is required. Install it: https://docs.astral.sh/uv/getting-started/installation/" >&2
  exit 1
}

if ! command -v specify >/dev/null 2>&1; then
  echo "Installing Specify CLI..."
  uv tool install specify-cli
fi
specify version >/dev/null

# Where the extension comes from: this checkout when run from the repo,
# otherwise the published repository archive.
if [ -f "$SCRIPT_DIR/extension.yml" ]; then
  EXT_SOURCE=("--dev" "$SCRIPT_DIR")
else
  EXT_SOURCE=("agy" "--from" "$EXT_REPO/archive/refs/heads/main.zip")
fi

if [ $# -ge 1 ]; then
  specify init "$1" --integration agy
  cd "$1"
elif [ -d .specify ]; then
  # Existing Spec Kit project: make sure the Antigravity integration is in.
  if [ ! -d .agents/skills ]; then
    specify integration install agy
  fi
else
  specify init . --here --integration agy
fi

echo "Installing the agy QA layer extension..."
specify extension add "${EXT_SOURCE[@]}" --force

# Antigravity rule (model_decision) so the agent follows the SDD workflow.
mkdir -p .agents/rules
if [ -f "$SCRIPT_DIR/antigravity/rules/speckit-sdd.md" ]; then
  cp "$SCRIPT_DIR/antigravity/rules/speckit-sdd.md" .agents/rules/speckit-sdd.md
  echo "Installed .agents/rules/speckit-sdd.md"
fi

echo
echo "Done. Open this folder in Antigravity and try:"
echo "  /speckit-constitution   establish project principles"
echo "  /speckit-specify        create a feature specification"
echo "  /speckit-agy-status     dashboard of all features"
