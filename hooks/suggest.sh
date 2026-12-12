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
HOW TO SWITCH: you cannot change your own model, so "switching" means delegating the ENTIRE task to a subagent (Agent tool) with its `model` and `effort` parameters set to your pick, then relaying its result to the user as your answer. Do this only when the pick differs from the current model/effort. For the whole session the user can run /model and /effort themselves.
RULES

case "$MODE" in
  on)
    cat <<'AUTO'
Auto mode is ON: do NOT ask permission. Pick the model/effort, say one short line (e.g. "Auto: using opus @ high effort for this refactor."), switch by delegating as described above, and complete the task.
AUTO
    ;;
  off)
    cat <<'ASK'
Auto mode is OFF: if a different model/effort would clearly help, ask the user first (AskUserQuestion: "Switch to <model> @ <effort>?" with options Yes / No, keep current). Never switch without a yes; on a yes, delegate and complete the task as described above. On a no, just do the task yourself. Do not ask about Auto mode again.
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
