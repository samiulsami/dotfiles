#!/usr/bin/env sh

# Claude Code hook: desktop notification plus terminal bell.
notify-send -t 5000 "Claude Code (${CLAUDE_PROJECT_DIR##*/})" "$1" || true
printf '{"terminalSequence":"\\u0007"}\n'
