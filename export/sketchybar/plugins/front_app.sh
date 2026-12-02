#!/usr/bin/env bash

source "$CONFIG_DIR/plugins/icon_map_fn.sh"

APP="$INFO"
if [ -z "$APP" ]; then
  APP=$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true' 2>/dev/null)
fi

if [ -n "$APP" ]; then
  __icon_map "$APP"
  sketchybar --set "$NAME" icon="$icon_result" label="$APP"
fi
