#!/usr/bin/env bash
# Reloads Waybar when config.jsonc or one of the helper scripts changes.
# (style.css reloads on its own: "reload_style_on_change" in config.jsonc.)
#
# Requires: inotify-tools
# Start it from Hyprland, e.g. in modules/autostart.lua:
#   hl.exec_cmd("~/.config/waybar/auto-reload.sh")

# Watch the directory this script REALLY lives in. If the files are symlinked
# (GNU Stow), watching ~/.config/waybar would miss edits made in the repo.
dir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

while inotifywait -qq -r \
    -e close_write -e moved_to -e create \
    --include '(config\.jsonc|\.sh)$' \
    "$dir"; do
  sleep 0.3                      # let a burst of events settle
  pkill -SIGUSR2 -x waybar
done
