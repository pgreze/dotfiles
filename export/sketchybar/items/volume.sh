#!/usr/bin/env bash

sketchybar --add item volume right \
  --set volume \
  icon.color="$BLUE" \
  label.color="$TEXT" \
  script="$PLUGIN_DIR/volume.sh" \
  --subscribe volume volume_change
