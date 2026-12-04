#!/usr/bin/env bash

inp=${1/#\~//$HOME/}
tmp_img=$HOME/.cache/tmpimage

dim=${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}

batdat() {
  bat "$tmp_img" --color=always -p ;}

if [[ $# -ne 1 ]]; then
  exit 1
fi

if [[ $dim == x ]]; then
  dim=$(stty size < /dev/tty | awk '{print $2 "x" $1}')
elif ! [[ $KITTY_WINDOW_ID ]] && ((FZF_PREVIEW_TOP + FZF_PREVIEW_LINES == $(stty size < /dev/tty | awk '{print $1}'))); then
  # https://github.com/junegunn/fzf/issues/2544
  dim=${FZF_PREVIEW_COLUMNS}x$((FZF_PREVIEW_LINES - 1))
fi

cliphist decode "$inp" 1>$tmp_img 2>/dev/null

if [[ $? -ne 0 ]]; then batdat
else 
  chafa $tmp_img -s $dim 2>/dev/null

  if [[ $? -ne 0 ]]; then batdat
  else 
    # bluhhhh
    echo 
  fi
fi

rm "$tmp_img"
