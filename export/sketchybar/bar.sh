#!/usr/bin/env bash

bar=(
  position=top
  topmost=window
  height=34
  margin=10
  y_offset=6
  corner_radius="$CORNER_RADIUS"
  border_color="$ACCENT_COLOR"
  border_width=2
  blur_radius=30
  color="$BAR_COLOR"
  padding_left=10
  padding_right=10
)

sketchybar --bar "${bar[@]}"
