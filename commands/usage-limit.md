---
description: Set your 5-hour and weekly usage limits (percent), e.g. /usage-limit 80 90 [block|warn]
argument-hint: <five_hour_%> <weekly_%> [block|warn]
---

Set the usage limits from `$ARGUMENTS` (first number = 5-hour %, second = weekly %, optional third = `block` or `warn`, default `block`).

Write this JSON to `~/.claude/usage-limit/config.json` (create the folder if needed):

```json
{ "five_hour": <n>, "seven_day": <n>, "mode": "<mode>" }
```

If no arguments are given, just show the current config and the current usage from `~/.claude/usage-limit/usage.json`.
Then confirm in one line. Do nothing else.
