---
description: Show or set usage limits. /limit = show, /limit 80 = set both, /limit 80 90 = 5-hour and weekly, /limit setup = one-time install
argument-hint: [80] [90] | setup | warn | block
---

Handle `$ARGUMENTS`. Be brief, one or two lines of output.

- **No arguments:** read `~/.claude/usage-limit/usage.json` and `config.json` and show: 5-hour % and weekly % used, the limits (default 80 / 90), and the mode. If usage.json is missing, say "no usage yet, run /limit setup".
- **One number (e.g. `80`):** set both limits to that number.
- **Two numbers (e.g. `80 90`):** first = 5-hour limit, second = weekly limit.
- **`warn` or `block`:** set the mode only. `block` stops tool calls at the limit, `warn` only reminds.
- **`setup`:** copy `${CLAUDE_PLUGIN_ROOT}/scripts/statusline.sh` to `~/.claude/usage-limit/statusline.sh`, make it executable, then tell the user to add this to `~/.claude/settings.json` (do not edit settings yourself):
  `"statusLine": { "type": "command", "command": "~/.claude/usage-limit/statusline.sh" }`

Config file: `~/.claude/usage-limit/config.json`, shape `{"five_hour":80,"seven_day":90,"mode":"block"}`. Keep existing values for anything not given. Create the folder if needed.
