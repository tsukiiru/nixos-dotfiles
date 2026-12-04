#!/usr/bin/env bash

PREVIEW=$HOME/.config/mango/scripts/wallpaper-fzf-preview.sh
WALLPAPERS=$HOME/.config/Wallpapers
selection=$(ls -1 $WALLPAPERS |
  fzf --layout=reverse --border=none --padding=0 --margin=0 \
  --list-border=none --ghost="select a wallpaper :3" \
  --preview-window=right:80% --preview-border=sharp \
  --footer="󰸉  wallpapers" \
  --preview="$PREVIEW {}")

[[ -z "$selection" ]] && exit 0

pkill swaybg >/dev/null
full_path="${WALLPAPERS}/${selection}"

echo "$full_path" > $HOME/.cache/wp

set -m
# neither nohup or disown works :/
# new process is the way to go then

swaybg -i ${full_path} -m fill &
