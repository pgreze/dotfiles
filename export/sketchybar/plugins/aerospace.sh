#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/plugins/icon_map_fn.sh"

SID="$1"
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused --format '%{workspace}')}"

if [ "$SENDER" = "mouse.entered" ]; then
  if [ "$SID" != "$FOCUSED" ]; then
    sketchybar --set "$NAME" background.drawing=on background.color="$SURFACE0"
  fi
  exit 0
fi

if [ "$SENDER" = "mouse.exited" ]; then
  if [ "$SID" != "$FOCUSED" ]; then
    sketchybar --set "$NAME" background.drawing=off background.color="$TRANSPARENT"
  fi
  exit 0
fi

APPS_INFO=$(aerospace list-windows --workspace "$SID" --json --format "%{monitor-appkit-nsscreen-screens-id}%{app-name}" 2>/dev/null)
if [ -z "$APPS_INFO" ]; then
  APPS_INFO="[]"
fi

icons=""
while IFS= read -r app; do
  [ -z "$app" ] && continue
  __icon_map "$app"
  if [ -n "$icons" ]; then
    icons+=" "
  fi
  icons+="$icon_result"
done < <(printf '%s' "$APPS_INFO" | jq -r '[.[]."app-name"] | unique[]')

monitor=$(printf '%s' "$APPS_INFO" | jq -r '.[0]."monitor-appkit-nsscreen-screens-id" // empty')
if [ -z "$monitor" ]; then
  if [ "$SID" = "$FOCUSED" ]; then
    monitor=$(aerospace list-monitors --focused --format '%{monitor-appkit-nsscreen-screens-id}' 2>/dev/null)
  fi
  monitor="${monitor:-1}"
fi

if [ "$SID" = "$FOCUSED" ]; then
  if [ -n "$icons" ]; then
    sketchybar --set "$NAME" \
      display="$monitor" \
      drawing=on \
      background.drawing=on \
      background.color="$ACCENT_COLOR" \
      icon.color="$CRUST" \
      icon.padding_right=4 \
      label="$icons" \
      label.drawing=on \
      label.color="$CRUST"
  else
    sketchybar --set "$NAME" \
      display="$monitor" \
      drawing=on \
      background.drawing=on \
      background.color="$ACCENT_COLOR" \
      icon.color="$CRUST" \
      icon.padding_right=7 \
      label="" \
      label.drawing=off
  fi
elif [ -n "$icons" ]; then
  sketchybar --set "$NAME" \
    display="$monitor" \
    drawing=on \
    background.drawing=off \
    background.color="$TRANSPARENT" \
    icon.color="$ACCENT_COLOR" \
    icon.padding_right=4 \
    label="$icons" \
    label.drawing=on \
    label.color="$SUBTEXT0"
else
  sketchybar --set "$NAME" drawing=off
fi
