# screenshot function, using grim slurp, and wayfreeze.

function sshot
    mkdir -p "$HOME/Pictures/Screenshots"
    command wayfreeze --after-freeze-cmd 'grim -g "$(slurp)" "$HOME/Pictures/Screenshots/$(date +%Y%m%d-%H%M%S).png"; pkill wayfreeze'
end
