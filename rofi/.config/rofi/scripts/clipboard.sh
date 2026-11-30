#!/usr/bin/env bash
# Clipboard history picker (cliphist + rofi).
#   Enter   copy the selected entry back to the clipboard
#   Alt+d   delete the selected entry from the history
#
# The history is filled by two watchers started from Hyprland's autostart:
#   wl-paste --type text  --watch cliphist store
#   wl-paste --type image --watch cliphist store
# Requires: cliphist, wl-clipboard, rofi

notify() { command -v notify-send >/dev/null && notify-send -a clipboard "$1" "$2"; }

for tool in cliphist wl-copy rofi; do
  if ! command -v "$tool" >/dev/null; then
    notify "Clipboard: '$tool' is not installed" ""
    exit 1
  fi
done

history=$(cliphist list)
if [[ -z $history ]]; then
  notify "Clipboard history is empty" "Are the watchers running? Check: pgrep -a wl-paste"
  exit 0
fi

# --display-columns 2 hides cliphist's numeric id; rofi still returns the full
# line, which `cliphist decode` / `cliphist delete` need.
choice=$(printf '%s\n' "$history" | rofi -dmenu -i -p "  Clipboard" \
           -display-columns 2 \
           -mesg "Enter: copy    Alt+d: delete entry" \
           -kb-custom-1 "Alt+d")
rc=$?

case $rc in
  0)  printf '%s' "$choice" | cliphist decode | wl-copy ;;
  10) printf '%s' "$choice" | cliphist delete ;;
esac
