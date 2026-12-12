---
name: model-suggester
description: Suggest the best Claude model and effort level for a task, and explain why. Use when the user asks which model or effort to use.
---
Pick a model and effort for the user's task:

| Task | Model | Effort |
|---|---|---|
| Quick lookup, tiny edit, formatting | haiku | low |
| Everyday coding, bug fix, explanation | sonnet | medium |
| Multi-file change, refactor, tricky debug, review | sonnet/opus | high |
| Architecture, hard algorithm, security, deep research | opus | xhigh/max |

Answer in one line: "Suggest <model> @ <effort> because <reason>." Respect the user's Auto setting in `~/.claude/model-suggester/auto` (on = apply, off/missing = ask first).
