# magick check ai images

function cai
    set -l f $argv[1]
    if test -z "$f" # if no additional path
        set f (ls -t ~/Pictures/Screenshots/*.png | head -1) # set to latest ss
    end
    test -f "$f"; or begin
        echo "no image found" ## if no ss, or no path to img, echo.
        return 1
    end
    magick "$f" -colorspace HSL -channel G -evaluate set 100% +channel -colorspace sRGB png:- | imv -
    # add full purple saturation to check ai use imv to display
end
