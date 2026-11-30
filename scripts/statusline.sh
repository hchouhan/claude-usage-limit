#!/usr/bin/env bash
# Claude Code status line script.
# Reads the status line JSON from stdin, saves the 5-hour and weekly usage
# to a file the hooks can read, and prints a short status line.
DIR="${CLAUDE_USAGE_LIMIT_DIR:-$HOME/.claude/usage-limit}"
mkdir -p "$DIR"
input=$(cat)

if ! command -v jq >/dev/null 2>&1; then echo "usage: install jq"; exit 0; fi

u5=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty' 2>/dev/null)
u7=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty' 2>/dev/null)

# Only save when this payload has usage. Never overwrite good data with nothing.
if [ -n "$u5$u7" ]; then
  tmp=$(mktemp "$DIR/usage.XXXXXX") && \
  echo "$input" | jq -c --argjson now "$(date +%s)" '{
    five_hour: (.rate_limits.five_hour // null),
    seven_day: (.rate_limits.seven_day // null),
    updated_at: $now
  }' > "$tmp" 2>/dev/null && jq -e . "$tmp" >/dev/null 2>&1 && mv "$tmp" "$DIR/usage.json" || rm -f "$tmp"
fi

out=""
[ -n "$u5" ] && out="5h ${u5%.*}%"
[ -n "$u7" ] && out="${out:+$out · }week ${u7%.*}%"
echo "${out:-usage: n/a}"
