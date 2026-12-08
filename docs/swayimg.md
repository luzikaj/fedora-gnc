# swayimg: pictures

swayimg is the kit's picture viewer: light, made for Wayland, every key
configurable. Pictures open in it from Luciole, Thunar, yazi and the
browser's downloads. It shows JPEG, PNG, WebP, GIF (animated), HEIC/HEIF,
AVIF, JPEG XL, SVG, TIFF and camera RAW files.

**Mod + F3** opens the gallery of your screenshots (`~/Pictures/Screenshots`).
From a terminal: `swayimg photo.jpg`, or `swayimg -g` for the folder you're in
as a gallery.

## Keys

| Key | Picture | Gallery (thumbnails) |
|---|---|---|
| **e** / **d** | previous / next picture | left / right |
| **t** / **h** | zoom in / out | up / down |
| arrows | move a zoomed picture | move |
| **F12** or BackSpace | fit to the window again | |
| **F9** / **F10** | rotate left / right | |
| **F11** | full screen | |
| Return | to the gallery | open the picture |
| Delete | leave the picture out of the list (the file stays) | |
| Esc | quit | quit |

## Where things are

- `~/.config/swayimg/init.lua` (swayimg 5 and newer) and
  `~/.config/swayimg/config` (older versions): the kit's keys. `gnc-update`
  refreshes them; for changes of your own, copy one and start swayimg with
  `--config=<your copy>`.
- Pictures used to open in ImageMagick's `display` window (a converter that
  came with the kit for previews, not a viewer). The kit makes swayimg the
  default unless you chose something else yourself:
  `xdg-mime query default image/png` shows which.
