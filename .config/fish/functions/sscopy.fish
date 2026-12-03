# screenshot using grim, slurp and wayfreeze but copied and put to clipboard.

function sscopy
    command wayfreeze --after-freeze-cmd 'grim -g "$(slurp)" - | wl-copy -t image/png; pkill wayfreeze'
end
