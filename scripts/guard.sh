#!/usr/bin/env bash
# PreToolUse hook: when usage passes a limit, block tool calls (mode "block")
# or just remind Claude (mode "warn").
. "$(dirname "$0")/lib.sh"

msg=""
over "$U5" "$L5" && msg="5-hour usage is ${U5}% (limit ${L5}%)."
over "$U7" "$L7" && msg="$msg Weekly usage is ${U7}% (limit ${L7}%)."
[ -z "$msg" ] && exit 0

# Never lock the user out: allow calls that touch the usage-limit folder,
# so Claude can still run /usage-limit:limit to raise the limit or switch to warn.
if [ -t 0 ]; then input=""; else input=$(cat); fi
case "$input" in *".claude/usage-limit"*) exit 0 ;; esac

if [ "$MODE" = "warn" ]; then
  jq -n --arg m "$msg Wrap up soon." '{hookSpecificOutput:{hookEventName:"PreToolUse",additionalContext:$m}}'
  exit 0
fi

echo "Usage limit reached: $msg Stop now. Summarise what is done and what is left, then wait for the user. The user can raise it with /usage-limit:limit 90 (or run: echo '{\"five_hour\":95,\"seven_day\":95}' > ~/.claude/usage-limit/config.json)." >&2
exit 2
