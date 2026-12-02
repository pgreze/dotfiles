#!/usr/bin/env bash

sketchybar --add item aerospace_mode left \
  --subscribe aerospace_mode aerospace_mode_change \
  --set aerospace_mode \
  icon="󰒓" \
  label="SERVICE" \
  icon.color="$CRUST" \
  label.color="$CRUST" \
  background.color="$PEACH" \
  background.drawing=on \
  icon.padding_left=7 \
  label.padding_right=7 \
  drawing=off \
  script="$PLUGIN_DIR/aerospace_mode.sh"

for sid in $(aerospace list-workspaces --all); do
  sketchybar --add item space."$sid" left \
    --subscribe space."$sid" aerospace_workspace_change front_app_switched display_change system_woke mouse.entered mouse.exited \
    --set space."$sid" \
    padding_left=2 \
    padding_right=2 \
    icon="$sid" \
    icon.padding_left=7 \
    icon.padding_right=4 \
    label.padding_left=2 \
    label.padding_right=7 \
    label.font="sketchybar-app-font:Regular:15.0" \
    background.color="$ACCENT_COLOR" \
    background.corner_radius=6 \
    background.height=24 \
    background.drawing=off \
    icon.color="$ACCENT_COLOR" \
    label.color="$SUBTEXT0" \
    click_script="aerospace workspace $sid" \
    script="$PLUGIN_DIR/aerospace.sh $sid"
done

sketchybar --add item space_separator left \
  --set space_separator \
  icon="│" \
  icon.color="$SURFACE1" \
  icon.padding_left=4 \
  icon.padding_right=6 \
  label.drawing=off \
  background.drawing=off
