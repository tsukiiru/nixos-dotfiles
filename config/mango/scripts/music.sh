#!/usr/bin/env bash

file="$(mpc listall | rofi -dmenu)" || exit 0
mangonag -T 2000 -m "Playing $file" -y overlay -s "" -f "Monofur Nerd Font 15" &&\
  mpc insert "$file" && mpc next >/dev/null
