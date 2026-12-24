# Lorien (infinite canvas)

[Lorien](https://github.com/mbrlabs/Lorien) is an infinite canvas for
drawing and taking notes by hand: brainstorming, sketches, quick diagrams. It
draws freehand strokes (pressure-sensitive with a drawing tablet), plus lines,
rectangles and circles. Open it from the launcher (Mod + ', type "lorien") or
with `lorien FILE.lorien`.

Compared with Excalidraw ([excalidraw.md](excalidraw.md)): Lorien is a real
program, works without a browser and keeps drawings as `.lorien` files; it has
no text boxes or shapes to connect.

## Keys (Lorien's own; Settings → Keybindings changes them)

| Key | Does |
|---|---|
| b | brush |
| l · r · c | line · rectangle · circle (Shift: 15° steps / a perfect circle) |
| e | eraser |
| s | select (drag); Delete removes, Ctrl + c / v / d copy, paste, duplicate |
| Esc | deselect |
| Space | centre the canvas on the mouse |
| Tab | hide the interface (distraction-free) |
| Ctrl + s · Ctrl + o · Ctrl + n | save · open · new tab |
| Ctrl + e | export as SVG |
| Ctrl + z / Ctrl + y | undo / redo |

Moving around: drag with the middle mouse button, zoom with the wheel. With
the kit's sticky Right Ctrl: tap it, then the key.

## Install and updates

Setup and `gnc-update` install it into `/opt/lorien` (version 0.6.0, the
latest release; its download is checked against a pinned sha256, because the
project publishes no checksums). It's an X11 program, so in niri it runs
through xwayland-satellite, like Steam. Remove it:

```
sudo rm -rf /opt/lorien /usr/local/bin/lorien /usr/share/applications/lorien.desktop /usr/share/icons/hicolor/scalable/apps/lorien.svg
```
