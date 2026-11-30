---
description: Show or set usage limits. /usage-limit:limit = show, /usage-limit:limit 80 = set both, /usage-limit:limit 80 90 = 5-hour and weekly, /usage-limit:limit setup = one-time install
argument-hint: [80] [90] | setup | warn | block
---

Handle `$ARGUMENTS`. Be brief, one or two lines of output.

- **No arguments:** read `~/.claude/usage-limit/usage.json` and `config.json` and show: 5-hour % and weekly % used, the limits (default 80 / 90), and the mode. If usage.json is missing, say "no usage yet, run /usage-limit:limit setup".
- **One number (e.g. `80`):** set both limits to that number.
- **Two numbers (e.g. `80 90`):** first = 5-hour limit, second = weekly limit.
- **`warn` or `block`:** set the mode only. `block` stops tool calls at the limit, `warn` only reminds.
- **`setup`:** the user typing this is their OK to change settings. Copy `${CLAUDE_PLUGIN_ROOT}/scripts/statusline.sh` to `~/.claude/usage-limit/statusline.sh` (chmod +x). Back up `~/.claude/settings.json`, then set `statusLine` to `{"type":"command","command":"~/.claude/usage-limit/statusline.sh"}` using jq. If a different `statusLine` already exists, do not overwrite it: say so and show the line to add. Finish with: "Done. Send one message, then /usage-limit:limit."

Config file: `~/.claude/usage-limit/config.json`, shape `{"five_hour":80,"seven_day":90,"mode":"block"}`. Keep existing values for anything not given. Create the folder if needed.
