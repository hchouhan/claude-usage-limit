---
description: One-time setup for the usage-limit plugin (installs the status line script)
---

1. Copy `${CLAUDE_PLUGIN_ROOT}/scripts/statusline.sh` to `~/.claude/usage-limit/statusline.sh` and make it executable.
2. Tell the user to add this to `~/.claude/settings.json` (do not edit settings yourself):

```json
"statusLine": { "type": "command", "command": "~/.claude/usage-limit/statusline.sh" }
```

3. Say that usage numbers appear after the first reply in a session, and that `/usage-limit 80 90` sets the limits.
