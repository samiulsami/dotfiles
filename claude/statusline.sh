#!/bin/sh
# Claude Code status line: starship draws it, styled by the "claude-code" profile in starship.toml.
# Starship ignores plan usage, so jq prints that as four lines, then the original JSON.
# The reads turn the lines into environment variables and leave the JSON for starship.
jq -rc '
  # Light yellow, orange, orange-red, red; keep in step with claude_context in starship.toml.
  def color: if . >= 95 then 196 elif . >= 75 then 202 elif . >= 50 then 208 elif . >= 25 then 228 else 250 end;
  # Five-cell bar and percentage, rounded like the starship context gauge.
  def bar: round | "\u001b[38;5;\(color)m" + ((. / 20) as $n | ($n | floor) as $full |
    ("█████"[:$full] + (if $n - $full >= 0.25 then "▒" else "" end) + "░░░░░")[:5] + " \(.)%");
  # Time until reset, e.g. 2d 11h 24m, without leading zero units.
  def left: (. - now) / 60 | ceil | select(. > 0) |
    (if . >= 1440 then "\(. / 1440 | floor)d " else "" end) +
    (if . >= 60 then "\(. % 1440 / 60 | floor)h " else "" end) + "\(. % 60)m";
  # Always exactly one line, empty if the value is missing or malformed.
  def line(value; style): try (value | numbers | style) // "";
  line(.rate_limits.five_hour.used_percentage; bar),
  line(.rate_limits.five_hour.resets_at; left),
  line(.rate_limits.seven_day.used_percentage; bar),
  line(.rate_limits.seven_day.resets_at; left),
  .
' | {
  read -r CLAUDE_5H
  read -r CLAUDE_5H_RESET
  read -r CLAUDE_7D
  read -r CLAUDE_7D_RESET
  export CLAUDE_5H CLAUDE_5H_RESET CLAUDE_7D CLAUDE_7D_RESET
  exec starship statusline claude-code
}
