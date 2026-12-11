#!/usr/bin/env bash
# Fade the active pane border from white to its state colour on focus change.
# A new run kills any run in progress, so rapid pane switches never stack.
pidfile=/tmp/tmux-focus-fade.pid
[ -f "$pidfile" ] && kill "$(cat "$pidfile")" 2>/dev/null
echo $$ > "$pidfile"
trap '[ "$(cat "$pidfile" 2>/dev/null)" = "$$" ] && rm -f "$pidfile"' EXIT
trap "exit 0" TERM   # superseded by a newer run: exit cleanly so tmux shows no "returned 143"

from=(255 255 255)      # flash colour
to=(130 185 235)        # #82B9EB
steps=16
for ((s = 0; s < steps; s++)); do
  c=""
  for k in 0 1 2; do
    v=$(( from[k] + (to[k] - from[k]) * s / (steps - 1) ))
    c+=$(printf '%02x' "$v")
  done
  tmux set -g pane-active-border-style "fg=#$c"
  sleep 0.07
done
# hand control back to the reactive state style
tmux set -g pane-active-border-style "#{E:@border_state}"
