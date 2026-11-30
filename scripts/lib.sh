#!/usr/bin/env bash
# Shared helpers. Sets: L5 L7 MODE U5 U7 (U5/U7 empty = usage unknown)
DIR="${CLAUDE_USAGE_LIMIT_DIR:-$HOME/.claude/usage-limit}"
L5=80; L7=90; MODE=block; U5=""; U7=""

command -v jq >/dev/null 2>&1 || exit 0
num() { [[ "$1" =~ ^[0-9]+(\.[0-9]+)?$ ]]; }

if [ -f "$DIR/config.json" ]; then
  v=$(jq -r '.five_hour // empty' "$DIR/config.json" 2>/dev/null); num "$v" && L5=$v
  v=$(jq -r '.seven_day // empty' "$DIR/config.json" 2>/dev/null); num "$v" && L7=$v
  v=$(jq -r '.mode // empty' "$DIR/config.json" 2>/dev/null); [ "$v" = warn ] && MODE=warn
fi

if [ -f "$DIR/usage.json" ]; then
  now=$(date +%s)
  # a window counts only if its used_percentage and resets_at are numbers and it has not reset yet
  for w in five_hour seven_day; do
    v=$(jq -r --arg w "$w" --argjson now "$now" \
      '.[$w] | select(type=="object" and (.used_percentage|type)=="number" and (.resets_at|type)=="number" and .resets_at > $now) | .used_percentage' \
      "$DIR/usage.json" 2>/dev/null)
    if [ "$w" = five_hour ]; then U5=$v; else U7=$v; fi
  done
fi

over() { # over <usage> <limit>
  [ -n "$1" ] && awk -v u="$1" -v l="$2" 'BEGIN{exit !(u>=l)}'
}
