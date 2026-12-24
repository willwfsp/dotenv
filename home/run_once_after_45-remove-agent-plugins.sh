#!/bin/bash
# Removes the two plugins that this repo used to install in the agents. Superpowers now lives in Kinnor's own
# repository, and Compound Engineering lost the trial. Delete this file after every Mac has applied it.
set -uo pipefail

export PATH="/opt/homebrew/bin:$PATH"

# remove <plugin> <its marketplace in Claude Code>. It fails when there is nothing to remove, and that is fine.
remove() {
  if command -v claude >/dev/null; then
    claude plugin uninstall "$1@$2" --scope user
    claude plugin marketplace remove "$2"
    rm -rf "$HOME/.claude/plugins/cache/$2"
  fi
  if command -v agy >/dev/null; then
    agy plugin uninstall "$1"
  fi
  rm -rf "$HOME/.local/share/agent-plugins/$1"
} >/dev/null 2>&1

remove superpowers superpowers-dev
remove compound-engineering compound-engineering-plugin
rmdir "$HOME/.local/share/agent-plugins" 2>/dev/null
exit 0
