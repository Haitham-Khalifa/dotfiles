#!/usr/bin/env bash
# Scrolling "title - artist". Scrolling pauses while the player is paused, and
# the output is empty (module hidden) when no player is running.
# Requires: playerctl, zscroll (AUR)

exec zscroll -l 20 \
    --delay 0.3 \
    --scroll-padding " | " \
    --match-command "playerctl status 2>/dev/null" \
    --match-text "Playing" "--scroll 1" \
    --match-text "Paused" "--scroll 0" \
    --update-check true \
    "playerctl metadata --format '{{title}} - {{artist}}' 2>/dev/null"
