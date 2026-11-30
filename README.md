# usage-limit

Gives Claude your 5-hour and weekly plan usage, so you can say "finish this task, but stay under 80%".

## How it works
- A status line script saves your usage to `~/.claude/usage-limit/usage.json`.
- On every prompt, Claude is told your usage and your limits.
- Before every tool call, a hook blocks (or warns) once a limit is reached.

## Install
```
claude plugin marketplace add hchouhan/claude-usage-limit && claude plugin install usage-limit@usage-limit-marketplace
```
Then type `/usage-limit:limit setup` once. That's it.

## Use it (one command)
- `/usage-limit:limit` shows usage and limits
- `/usage-limit:limit 80` stops tool calls at 80% for both windows
- `/usage-limit:limit 80 90` 80% of the 5-hour window, 90% of the week
- `/usage-limit:limit warn` only reminds Claude, `/usage-limit:limit block` stops it (default)

## Notes
- Needs `jq`.
- It is a best-effort gate on tool calls. Work already running can overshoot the limit a little.
- Usage data exists only for Claude.ai subscribers (Pro, Max, Team) and appears after the first reply in a session.
- Numbers update only while the status line runs.
- Already have a status line? Call `statusline.sh` from yours; it only needs the JSON on stdin.

MIT
