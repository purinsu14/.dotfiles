#!/bin/sh
dir=$(dirname "$0")
url='https://wttr.is'
fallbackurl='https://wttr.in'

if ! text=$(curl -fsS -m 10 "$url?m&format=%c+%f"); then
  text=$(curl -fsS -m 10 "$fallbackurl?m&format=%c+%f") || {
    printf '{"text":"⚠️","tooltip":"Weather unavailable"}\n'
    exit 0
  }
fi
text=$(printf '%s' "$text" | sed 's/+//')   # "+27°C" -> "27°C"

raw=$(curl -fsS -m 10 "$url?m&QT") || raw="Forecast unavailable"

tip=$(printf '%s\n' "$raw" | perl "$dir/weathertooltip.pl")

jq -nc --arg text "$text" --arg tip "$tip" '{text: $text, tooltip: $tip}'
