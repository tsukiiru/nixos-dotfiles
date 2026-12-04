#!/usr/bin/env bash

PREVIEW=$HOME/.config/mango/scripts/cliphist-fzf-preview.sh

cliphist list |
  fzf --layout=reverse --border=none --padding=0 --margin=0 \
  --list-border=none --ghost="search history" \
  --preview-window=right:60% --preview-border=sharp \
  --footer="  clipboard history" \
  --preview "$PREVIEW {}" |
  awk '{printf $1|"cliphist decode";}' | wl-copy $1 || exit 0
