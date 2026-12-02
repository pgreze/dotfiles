#!/usr/bin/env bash

sketchybar --add item calendar right \
  --set calendar \
  icon="󰃰" \
  icon.color="$LAVENDER" \
  label.color="$TEXT" \
  update_freq=30 \
  script="$PLUGIN_DIR/calendar.sh"
