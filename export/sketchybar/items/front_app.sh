#!/usr/bin/env bash

sketchybar --add item front_app left \
  --set front_app \
  background.drawing=off \
  icon.font="sketchybar-app-font:Regular:15.0" \
  icon.color="$LAVENDER" \
  label.color="$TEXT" \
  script="$PLUGIN_DIR/front_app.sh" \
  --subscribe front_app front_app_switched
