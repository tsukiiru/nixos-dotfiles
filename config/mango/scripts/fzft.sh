#!/usr/bin/env bash

SCRIPTS="$HOME/.config/mango/scripts/"

[ $# -ne 1 ] && exit 1

mmsg get all-clients | jq '.[][]|select(.appid=="fzft").pid' | xargs pkill -p

case "$1" in
  hist) foot -a fzft -T hist -e $HOME/.config/mango/scripts/cliphist.sh ;;
  wp) foot -a fzft -T wp -e $HOME/.config/mango/scripts/wallpaper.sh ;;
  *) echo $1;;
esac
