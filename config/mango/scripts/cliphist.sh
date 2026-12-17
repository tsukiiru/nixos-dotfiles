#!/usr/bin/env bash

PREVIEW=$HOME/.config/mango/scripts/cliphist-fzf-preview.sh
PREVIEW_LABEL='ctrl+o:open,ctrl+q:delete'
FZFARGS='ctrl-o:execute-silent(set -m; cliphist decode {} | imv - &)+abort,ctrl-q:execute-silent(echo {} | cliphist delete)+reload(cliphist list)'
# currently this uses imv for everything, not just images
# maybe i'll fix that but only i use it sooo ;3

cliphist list |
  fzf --reverse --padding=0 --margin=0 \
  --ghost="search history" \
  --preview-window=right:60% --preview-border=sharp \
  --footer="  clipboard history" \
  --preview-label="$PREVIEW_LABEL" --bind="$FZFARGS" \
  --preview "$PREVIEW {}" |
  awk '{printf $1|"cliphist decode";}' | wl-copy $1 || exit 0
