#!/usr/bin/env bash

if [ "$SENDER" = "volume_change" ] && [ -n "$INFO" ]; then
  VOLUME="$INFO"
else
  MUTED=$(osascript -e 'output muted of (get volume settings)' 2>/dev/null)
  if [ "$MUTED" = "true" ]; then
    VOLUME=0
  else
    VOLUME=$(osascript -e 'output volume of (get volume settings)' 2>/dev/null)
  fi
fi

VOLUME="${VOLUME:-0}"

case "$VOLUME" in
  [6-9][0-9]|100) ICON="󰕾" ;;
  [3-5][0-9])     ICON="󰖀" ;;
  [1-9]|[1-2][0-9]) ICON="󰕿" ;;
  *)              ICON="󰖁" ;;
esac

sketchybar --set "$NAME" icon="$ICON" label="${VOLUME}%"
