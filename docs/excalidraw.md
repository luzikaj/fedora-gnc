# Excalidraw (whiteboard)

[Excalidraw](https://excalidraw.com) draws diagrams, flowcharts and sketches
that look hand-drawn. It has no Linux app (its makers keep only the web
version), so the kit opens it **in its own window**, without browser tabs or
bars: launcher (Mod + ', type "excal"), or `excalidraw` in a terminal. It uses
Chrome (or Brave / Chromium) and works offline once it has been opened.

## Keys (Excalidraw's own)

| Key | Tool |
|---|---|
| 1 / v | select |
| 2 r · 3 d · 4 o | rectangle · diamond · ellipse |
| 5 a · 6 l | arrow · line |
| 7 p | pencil (free draw) |
| 8 t | text |
| 9 | image |
| 0 e | eraser |
| Space + drag | move around the canvas |
| ? | every shortcut |

The tools are on the number row and letters, so the right hand reaches most of
them; Ctrl shortcuts go with the kit's sticky Right Ctrl (tap it, then the key).

## Saving

Drawings stay in the browser by themselves, but only there. To keep one as a
file: **Ctrl + S** saves a `.excalidraw` file (open it again with **Ctrl + O**);
the menu (☰) → **Export image** saves PNG or SVG. Sharing a live drawing with
someone: the **Share** button (top right) gives a link.

## In Obsidian

The **Excalidraw plugin** for Obsidian draws inside your notes: a drawing is a
file in the vault, and a note shows it with `![[drawing.excalidraw]]`. With
Obsidian closed:

```
gnc-obsidian                    # your vaults, and whether they have it
gnc-obsidian excalidraw         # into every vault Obsidian knows
gnc-obsidian excalidraw ~/Notes # or just this one
```

It downloads the plugin's latest release (the same files Obsidian's plugin
browser gets) and turns it on. Then, once per vault in Obsidian: **Settings →
Community plugins → Turn on community plugins**. A new drawing: **Ctrl + P**,
"Excalidraw: Create new drawing". Obsidian updates the plugin itself
(Settings → Community plugins → Check for updates).
