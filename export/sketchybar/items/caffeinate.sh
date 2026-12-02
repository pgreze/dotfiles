#!/usr/bin/env bash

sketchybar --add item caffeinate right \
  --set caffeinate \
  icon="󰾪" \
  icon.color="$OVERLAY0" \
  label.drawing=off \
  script="$PLUGIN_DIR/caffeinate.sh" \
  click_script="$PLUGIN_DIR/caffeinate.sh"
