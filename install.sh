#!/usr/bin/env bash
# One-line install:  curl -fsSL https://raw.githubusercontent.com/beangotbaked/ClaudeSuggestions/main/install.sh | bash
set -euo pipefail
if command -v claude >/dev/null 2>&1; then
  claude plugin marketplace add beangotbaked/ClaudeSuggestions
  claude plugin install model-suggester@claudesuggestions
  echo "Installed. Restart Claude Code, then send any prompt."
else
  echo "Claude Code CLI not found. Inside Claude Code run:"
  echo "  /plugin marketplace add beangotbaked/ClaudeSuggestions"
  echo "  /plugin install model-suggester@claudesuggestions"
  exit 1
fi
