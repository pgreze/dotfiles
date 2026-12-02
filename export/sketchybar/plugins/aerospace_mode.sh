#!/usr/bin/env bash

CURRENT_MODE=$(aerospace list-modes --current 2>/dev/null)

if [ -z "$CURRENT_MODE" ] || [ "$CURRENT_MODE" = "main" ]; then
  sketchybar --set "$NAME" drawing=off
else
  LABEL=$(printf '%s' "$CURRENT_MODE" | tr '[:lower:]' '[:upper:]')
  sketchybar --set "$NAME" drawing=on label="$LABEL"
fi
