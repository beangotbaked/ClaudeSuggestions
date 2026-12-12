---
description: Turn model-suggester Auto mode on or off
allowed-tools: AskUserQuestion, Bash
---
Ask the user with AskUserQuestion (one question, header "Auto mode") to pick exactly one option:

- **Auto On** — you switch model and effort when helpful, without asking each time.
- **Auto Off** — you suggest and ask permission before changing.

Then save it:

- Auto On: `mkdir -p ~/.claude/model-suggester && echo on > ~/.claude/model-suggester/auto`
- Auto Off: `mkdir -p ~/.claude/model-suggester && echo off > ~/.claude/model-suggester/auto`

Confirm in one short line, e.g. "Auto is now On." Do nothing else.
