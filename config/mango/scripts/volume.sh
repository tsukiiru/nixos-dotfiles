#!/usr/bin/env bash
volume=$(wpctl get-volume @DEFAULT_SINK@)

if [[ "$volume" = *"[MUTED]" ]]; then
	text="Muted"
  notify-send -t 1000 -a 'wp-vol' "$text"
else
	text="Volume:"
  volume=$(echo "$volume" | awk '{print $2}')
  volume=$(echo "( $volume * 100 ) / 1" | bc)

  notify-send -t 1000 -a 'wp-vol' -h string:x-canonical-private-synchronous:volume -h int:value:$volume "$text ${volume}%"
fi

