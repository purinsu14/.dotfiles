#!/bin/sh
# usage: brightness.sh [up|down]   (no arg = print current value for waybar)
# ddcutil is slow (~1s per call), so the value is cached and the monitor is
# only asked once. Scrolling updates the cache + bar instantly, and a single
# background worker sends the latest value to the monitor.
BUS=5   # from `ddcutil detect`: /dev/i2c-(number)
STEP=5
cache=${XDG_RUNTIME_DIR:-/tmp}/brightness
lock=$cache.lock

# first run: read the real value once (lock so both bar modules don't race)
if [ ! -s "$cache" ]; then
  (
    flock 8
    # terse output looks like: VCP 10 C 40 100
    [ -s "$cache" ] || ddcutil --bus "$BUS" -t getvcp 10 | awk '{print $4}' > "$cache"
  ) 8>"$lock"
fi

cur=$(cat "$cache" 2>/dev/null)
[ -z "$cur" ] && exit 1

case "$1" in
  up)   new=$((cur + STEP)) ;;
  down) new=$((cur - STEP)) ;;
esac

if [ -n "$new" ]; then
  [ "$new" -gt 100 ] && new=100
  [ "$new" -lt 0 ] && new=0
  cur=$new
  echo "$cur" > "$cache"
  pkill -RTMIN+8 waybar
  # one worker at a time; it keeps going until the monitor matches the cache
  (
    flock -n 9 || exit 0
    while :; do
      want=$(cat "$cache")
      ddcutil --bus "$BUS" --noverify setvcp 10 "$want"
      [ "$(cat "$cache")" = "$want" ] && break
    done
  ) 9>"$lock" >/dev/null 2>&1 &
fi

printf '{"text":"%s","percentage":%s,"tooltip":"Brightness: %s%%"}\n' "$cur%" "$cur" "$cur"
