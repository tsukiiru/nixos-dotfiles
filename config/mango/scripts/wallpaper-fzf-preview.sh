#!/usr/bin/env bash

WALLPAPERS=$HOME/.config/Wallpapers
name=${1/#\~//$HOME/}

dim=${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}

if [[ $# -ne 1 ]]; then
  exit 1
fi

if [[ $dim == x ]]; then
  dim=$(stty size < /dev/tty | awk '{print $2 "x" $1}')
elif ! [[ $KITTY_WINDOW_ID ]] && ((FZF_PREVIEW_TOP + FZF_PREVIEW_LINES == $(stty size < /dev/tty | awk '{print $1}'))); then
  # https://github.com/junegunn/fzf/issues/2544
  dim=${FZF_PREVIEW_COLUMNS}x$((FZF_PREVIEW_LINES - 1))
fi

full_path="${WALLPAPERS}/${name}"

chafa ${full_path} -s $dim 2>/dev/null
