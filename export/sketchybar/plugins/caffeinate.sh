#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"

is_running() {
  pgrep -f "caffeinate -id" >/dev/null 2>&1
}

if [ -n "${BUTTON:-}" ]; then
  if is_running; then
    pkill -f "caffeinate -id" >/dev/null 2>&1
  else
    nohup caffeinate -id >/dev/null 2>&1 &
  fi
fi

if is_running; then
  sketchybar --set "$NAME" icon="󰅶" icon.color="$PEACH"
else
  sketchybar --set "$NAME" icon="󰾪" icon.color="$OVERLAY0"
fi
