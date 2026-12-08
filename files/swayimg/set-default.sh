#!/bin/bash
# set-default.sh: pictures open in swayimg, for the user running it.
# A choice of your own stays, unless it's ImageMagick's "display" window
# (a converter, not a viewer: what pictures used to open in).
command -v xdg-mime >/dev/null && [[ -f /usr/share/applications/swayimg.desktop ]] || exit 0
for t in image/jpeg image/png image/gif image/webp image/bmp image/tiff image/heic \
         image/heif image/avif image/jxl image/svg+xml image/x-portable-pixmap image/qoi; do
    cur="$(xdg-mime query default "$t" 2>/dev/null)"
    if [[ -z $cur || $cur == display* || $cur == *[Ii]mage[Mm]agick* ]]; then
        xdg-mime default swayimg.desktop "$t"
    fi
done
exit 0
