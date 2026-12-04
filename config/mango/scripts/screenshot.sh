#!/usr/bin/env bash

mkdir -p "$HOME/Pictures/Screenshots"
filepath="$HOME/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).jpg"

case "${1:-fullscreen}" in
  window)
    g=$(mmsg get focusing-client | jq -r '"\(.x),\(.y) \(.width)x\(.height)"')
    [ -z "$g" ] && exit 1 
    grim -t jpeg -q 100 -g "$g" "$filepath" ;;
  region) 
    p=$(mktemp -u).fifo; mkfifo "$p"
    wayfreeze --after-freeze-timeout 100 --after-freeze-cmd "echo > $p" & wp=$!
    read -r < "$p"; g=$(slurp -d)
    if [ -z "$g" ]; then kill "$wp" 2>/dev/null; rm -f "$p"; exit 1; fi
    grim -t jpeg -q 100 -g "$g" "$filepath"
    kill "$wp" 2>/dev/null; rm -f "$p" ;;
  *) grim -t jpeg -q 100 "$filepath";;
esac

wl-copy < "$filepath"

mangonag -T 2000 -m "Saved screenshot to $filepath!" -y overlay -s "" -f "Monofur Nerd Font 15"
