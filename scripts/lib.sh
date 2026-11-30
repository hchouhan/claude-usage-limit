#!/usr/bin/env bash
# Shared helpers. Sets: L5 L7 MODE U5 U7 (usage may be empty if unknown)
DIR="${CLAUDE_USAGE_LIMIT_DIR:-$HOME/.claude/usage-limit}"
L5=80; L7=90; MODE=block; U5=""; U7=""

command -v jq >/dev/null 2>&1 || exit 0

if [ -f "$DIR/config.json" ]; then
  L5=$(jq -r '.five_hour // 80' "$DIR/config.json")
  L7=$(jq -r '.seven_day // 90' "$DIR/config.json")
  MODE=$(jq -r '.mode // "block"' "$DIR/config.json")
fi

if [ -f "$DIR/usage.json" ]; then
  now=$(date +%s)
  # ignore a window once its reset time has passed
  U5=$(jq -r --argjson now "$now" '.five_hour | select(. != null and (.resets_at // 0) > $now) | .used_percentage // empty' "$DIR/usage.json")
  U7=$(jq -r --argjson now "$now" '.seven_day | select(. != null and (.resets_at // 0) > $now) | .used_percentage // empty' "$DIR/usage.json")
fi

over() { # over <usage> <limit>
  [ -n "$1" ] && awk -v u="$1" -v l="$2" 'BEGIN{exit !(u>=l)}'
}
