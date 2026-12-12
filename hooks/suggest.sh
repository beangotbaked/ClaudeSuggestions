#!/usr/bin/env bash
# UserPromptSubmit hook: whatever this prints to stdout is added to Claude's context.
# State lives in ~/.claude/model-suggester/auto  (contents: "on" or "off"; missing = not asked yet)

STATE_DIR="${HOME}/.claude/model-suggester"
STATE_FILE="${STATE_DIR}/auto"
INPUT="$(cat)"

# Don't interfere with slash commands (e.g. /suggestionauto, /model).
case "$INPUT" in
  *'"prompt":"/'*|*'"prompt": "/'*) exit 0 ;;
esac

MODE="$([ -f "$STATE_FILE" ] && tr -d "[:space:]" < "$STATE_FILE")"

cat <<RULES
[model-suggester]
Before doing the user's task, judge which model and effort level fit it best:
- haiku, low effort: quick lookups, tiny edits, formatting, simple questions.
- sonnet, medium effort: everyday coding, bug fixes, explanations, small features.
- sonnet or opus, high effort: multi-file changes, refactors, tricky debugging, reviews.
- opus, xhigh/max effort: architecture, hard algorithms, security work, deep research, long-horizon tasks.
If the prompt is trivial or the current setup already fits, say nothing and just do the task.
How to apply a suggestion: run the task through a subagent (Agent tool) with its model and effort set to the suggestion. For the whole session the user can run /model and /effort themselves (you cannot run slash commands).
RULES

case "$MODE" in
  on)
    cat <<'AUTO'
Auto mode is ON: do NOT ask permission. If a different model/effort would clearly help, apply it and note it in one short line (e.g. "Auto: using opus @ high effort for this refactor.").
AUTO
    ;;
  off)
    cat <<'ASK'
Auto mode is OFF: if a different model/effort would clearly help, ask the user first (AskUserQuestion: "Switch to <model> @ <effort>?" with options Yes / No, keep current). Never apply it without a yes. Do not ask about Auto mode again.
ASK
    ;;
  *)
    cat <<ONCE
Auto mode has NOT been chosen yet (first run). BEFORE the task, use AskUserQuestion once: "Let me go on Auto? On Auto I switch model and effort when helpful without asking each time. Otherwise I ask first." Options: "Auto On" / "Auto Off".
Then save the answer: mkdir -p "${STATE_DIR}" && echo on > "${STATE_FILE}"   (or "off"). Then continue with the task under that mode (on = apply silently, off = ask before applying). Never ask this question again; the user can change it any time with /suggestionauto.
ONCE
    ;;
esac
exit 0
