#!/usr/bin/env sh

# Claude Code hook: terminal bell, forwarded to the host terminal as a notification.
printf '{"terminalSequence":"\\u0007"}\n'
