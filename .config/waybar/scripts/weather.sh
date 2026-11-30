#!/bin/sh
url='https://wttr.in/Semarang'

text=$(curl -fsS -m 10 "$url?m&format=%c+%f") || {
  printf '{"text":"⚠️","tooltip":"Weather unavailable"}\n'
  exit 0
}
text=$(printf '%s' "$text" | sed 's/+//')   # "+27°C" -> "27°C"

# n = narrow, Q = no header, T = no color codes
raw=$(curl -fsS -m 10 "$url?m&nQT") || raw="Forecast unavailable"
tip=$(printf '%s' "$raw" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')   # pango markup

jq -nc --arg text "$text" --arg tip "$tip" '{text: $text, tooltip: $tip}'
