#!/usr/bin/env bash
# Current position / track length, e.g. 1:23/3:45. Empty when no player runs.
# Waybar calls this every second (interval = 1 in config.jsonc).

exec playerctl metadata --format '{{duration(position)}}/{{duration(mpris:length)}}' 2>/dev/null
