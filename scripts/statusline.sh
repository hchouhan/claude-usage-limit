#!/usr/bin/env bash
# Claude Code status line script.
# Reads the status line JSON from stdin, saves the 5-hour and weekly usage
# to a file the hooks can read, and prints a short status line.
DIR="${CLAUDE_USAGE_LIMIT_DIR:-$HOME/.claude/usage-limit}"
mkdir -p "$DIR"
input=$(cat)

if command -v jq >/dev/null 2>&1; then
  echo "$input" | jq -c --argjson now "$(date +%s)" '{
    five_hour: (.rate_limits.five_hour // null),
    seven_day: (.rate_limits.seven_day // null),
    updated_at: $now
  }' > "$DIR/usage.json.tmp" 2>/dev/null && mv "$DIR/usage.json.tmp" "$DIR/usage.json"

  u5=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
  u7=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
  out=""
  [ -n "$u5" ] && out="5h ${u5%.*}%"
  [ -n "$u7" ] && out="${out:+$out · }week ${u7%.*}%"
  echo "${out:-usage: n/a}"
else
  echo "usage: install jq"
fi
