#!/bin/bash
# Logs how much of each AI subscription is left, as "time,quota,window,percent left".
# A LaunchAgent runs it every hour. A quota it can't read becomes a line too, never silence.
set -uo pipefail

log="${QUOTA_LOG:-$HOME/Library/Logs/agent-quota.csv}"
now=$(date +%Y-%m-%dT%H:%M:%S%z)

# macOS has no `timeout`.
limit() { perl -e 'alarm shift; exec @ARGV or exit 127' "$@"; }

antigravity() {
  limit 60 agy usage </dev/null 2>/dev/null | awk -F'\t' '
    $3 ~ /^[0-9]+%$/ {
      group = ($1 ~ /^Gemini/) ? "gemini" : "antigravity-claude-gpt"
      window = ($2 ~ /^Weekly/) ? "week" : "5h"
      print group "," window "," $3 + 0
    }'
}

# `/usage` calls no model. Its answer is text for people and says how much was used, not what is left.
claude_pro() {
  (cd "$HOME" && limit 60 claude -p "/usage" --output-format json --no-session-persistence </dev/null 2>/dev/null) |
    jq -r '.result // empty' 2>/dev/null | awk '
      /^Current session:/ { window = "5h" }
      /^Current week \(all models\):/ { window = "week" }
      window && match($0, /[0-9]+% used/) { print "claude-pro," window "," 100 - substr($0, RSTART) }
      { window = "" }'
}

record() { # <name> <lines>
  if [ "$(grep -c . <<<"$2")" -lt 2 ]; then
    echo "$now,$1,,could not read"
  else
    sed "s/^/$now,/" <<<"$2"
  fi
}

mkdir -p "$(dirname "$log")"
[ -s "$log" ] || echo "time,quota,window,percent left" >"$log"
{
  record antigravity "$(antigravity)"
  record claude-pro "$(claude_pro)"
} >>"$log"
