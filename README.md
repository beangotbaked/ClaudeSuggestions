# ClaudeSuggestions (model-suggester)

A Claude Code plugin where Claude reads each prompt and suggests the best **model** and **effort level** for it, then asks before switching. 

- **Ask-first by default** — "Switch to opus @ high effort?" Yes / No.
- **First prompt after install** — Claude asks once: **Auto On** or **Auto Off**. Your answer is saved.
- **Change your mind any time** — type `/suggestionauto` and pick **Auto On** or **Auto Off**.
- Trivial prompts are left alone, so you won't be nagged.

## Install

**Option 1 — paste this into Claude Code (no website needed):**

> Install the model-suggester plugin: run `claude plugin marketplace add beangotbaked/ClaudeSuggestions` then `claude plugin install model-suggester@claudesuggestions`, then tell me to restart.

**Option 2 — one line in your terminal:**

```bash
curl -fsSL https://raw.githubusercontent.com/beangotbaked/ClaudeSuggestions/main/install.sh | bash
```

**Option 3 — inside Claude Code:**

```
/plugin marketplace add beangotbaked/ClaudeSuggestions
/plugin install model-suggester@claudesuggestions
```

Restart Claude Code, then send any prompt.

## How it works

| File | Purpose |
|---|---|
| `hooks/suggest.sh` | Runs on every prompt; tells Claude to pick a model/effort and which mode (first-run / on / off) applies |
| `commands/suggestionauto.md` | The `/suggestionauto` command (Auto On / Auto Off) |
| `skills/model-suggester/SKILL.md` | Model/effort guidance, also used when you ask "which model should I use?" |
| `.claude-plugin/*` | Plugin and marketplace manifests |

Your setting is stored in `~/.claude/model-suggester/auto` (`on` or `off`). Delete that file to be asked again.

## Honest limitation

Claude can't run `/model` or `/effort` itself. "Switching" means Claude runs your task in a subagent set to the suggested model and effort. To change the whole session, run `/model` and `/effort` yourself — Claude will tell you what to pick.

## License

MIT
