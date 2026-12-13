#!/usr/bin/env bash

file="$(mpc listall | rofi -dmenu)" || exit 0
notify-send -t 2000 "Playing $file" &&\
  mpc insert "$file" && mpc next >/dev/null
