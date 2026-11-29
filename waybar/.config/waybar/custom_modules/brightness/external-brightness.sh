#!/usr/bin/env bash
# External monitor brightness over DDC/CI. Used by Waybar AND Hyprland.
#
#   external-brightness.sh get     JSON for the Waybar module (default)
#   external-brightness.sh up      raise by STEP, then refresh the Waybar module
#   external-brightness.sh down    lower by STEP, then refresh the Waybar module
#
# Requires: ddcutil (plus I2C permissions, see the README).
# Run `ddcutil detect` to find your monitor. `--model <name>` is more stable
# than `--bus N`, because bus numbers can change between boots.

DDC_ARGS=(--model P2718EC)
STEP=10            # raw VCP units per step (= percent on monitors with max 100)
WAYBAR_SIGNAL=8    # must match "signal" of custom/brightness-external in config.jsonc
LOCK="${XDG_RUNTIME_DIR:-/tmp}/waybar-external-brightness.lock"

# Only one ddcutil call at a time: DDC over I2C does not tolerate concurrent access.
exec 9>"$LOCK"

get() {
  flock -w 5 9 || exit 0
  local cur max
  read -r cur max < <(
    ddcutil "${DDC_ARGS[@]}" --terse getvcp 10 2>/dev/null |
      awk '$1 == "VCP" && $2 == "10" && $3 == "C" { print $4, $5 }'
  )
  if [[ -z ${cur:-} || -z ${max:-} ]] || (( max == 0 )); then
    echo '{"text": ""}'          # monitor not connected: the module hides itself
    return
  fi
  local pct=$(( cur * 100 / max ))
  printf '{"text": "%d%%", "percentage": %d, "tooltip": "External monitor brightness: %d%%\\nScroll to adjust"}\n' \
    "$pct" "$pct" "$pct"
}

adjust() {   # $1 = + or -
  # Busy? Drop this key press instead of queueing it, so holding a key
  # (25 repeats/s) cannot pile up dozens of slow ddcutil processes.
  flock -n 9 || exit 0
  ddcutil "${DDC_ARGS[@]}" setvcp 10 "$1" "$STEP" >/dev/null 2>&1
  flock -u 9
  pkill -RTMIN+"$WAYBAR_SIGNAL" -x waybar
}

case "${1:-get}" in
  get)  get ;;
  up)   adjust + ;;
  down) adjust - ;;
  *)    echo "usage: ${0##*/} [get|up|down]" >&2; exit 2 ;;
esac
