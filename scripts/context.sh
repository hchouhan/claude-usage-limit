#!/usr/bin/env bash
# UserPromptSubmit hook: tells Claude the current usage and the limits.
. "$(dirname "$0")/lib.sh"
if [ -z "$U5$U7" ]; then
  echo "Plan usage is unknown right now (limits are not being enforced). The user can run /usage-limit:limit setup."
  exit 0
fi
echo "Plan usage: 5-hour window ${U5:-unknown}% used (limit ${L5}%), weekly ${U7:-unknown}% used (limit ${L7}%). Stay under these limits. If a task will not fit, say so and stop at a safe point."
