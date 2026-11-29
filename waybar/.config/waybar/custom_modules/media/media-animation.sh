#!/usr/bin/env bash
# Equalizer-style bars while a player is "Playing". Prints an empty line
# (module hides) otherwise.
#
# A single long-lived `playerctl --follow status` reports state changes; the
# old version started a new playerctl process every 100 ms.

frames=("▂▄▆" "▄▂▆" "▄▆▂" "▆▄▂" "▆▂▄")
delay=0.15
i=0
status=""
last="unset"
follow_pid=""

start_follow() {
  # explicit `exec` so $! is always the playerctl PID that cleanup() kills
  exec {fd}< <(exec playerctl --follow status 2>/dev/null)
  follow_pid=$!
}

cleanup() { [[ -n $follow_pid ]] && kill "$follow_pid" 2>/dev/null; }
trap cleanup EXIT
trap 'exit 0' TERM INT

start_follow

while :; do
  # Waits up to $delay for a status change; this doubles as the frame delay.
  read -r -t "$delay" -u "$fd" line
  rc=$?
  if (( rc == 0 )); then
    status=$line
  elif (( rc < 128 )); then
    # EOF: playerctl exited (for example the last player closed). Restart it.
    status=""
    exec {fd}<&-
    sleep 1
    start_follow
  fi

  if [[ $status == "Playing" ]]; then
    out=${frames[i]}
    i=$(( (i + 1) % ${#frames[@]} ))
  else
    out=""
  fi

  if [[ $out != "$last" ]]; then
    printf '%s\n' "$out"
    last=$out
  fi
done
