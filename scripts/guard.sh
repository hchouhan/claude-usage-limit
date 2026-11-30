#!/usr/bin/env bash
# PreToolUse hook: when usage passes a limit, block tool calls (mode "block")
# or just remind Claude (mode "warn").
. "$(dirname "$0")/lib.sh"

msg=""
over "$U5" "$L5" && msg="5-hour usage is ${U5}% (limit ${L5}%)."
over "$U7" "$L7" && msg="$msg Weekly usage is ${U7}% (limit ${L7}%)."
[ -z "$msg" ] && exit 0

if [ "$MODE" = "warn" ]; then
  jq -n --arg m "$msg Wrap up soon." '{hookSpecificOutput:{hookEventName:"PreToolUse",additionalContext:$m}}'
  exit 0
fi

echo "Usage limit reached: $msg Stop now. Summarise what is done and what is left, and wait for the user." >&2
exit 2
