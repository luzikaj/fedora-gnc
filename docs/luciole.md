# Luciole: Noctalia's file manager

Luciole is the file manager from the Noctalia project: native Wayland,
quick to start, smooth in huge folders, with Columns (Miller) view, tabs,
split view and previews. It takes its colours from Noctalia's palette, and it
also draws the **Open / Save** windows of other apps (browsers, editors…).
Thunar stays installed; Luciole is the default.

**Mod + F6** opens it (Thunar when Luciole isn't installed).

## The kit's keys

Luciole wants a modifier on every letter key, so the directions are on
**Ctrl** (Right Ctrl is sticky: tap it, then the letter).

| Keys | What |
|---|---|
| **Ctrl + e** / BackSpace | up a level (left) |
| **Ctrl + d** / Enter | open the file, go into the folder (right) |
| **Ctrl + h** / **Ctrl + t** | down / up in lists and dialogs (arrows everywhere) |
| **F12** | show / hide hidden files (was Ctrl + H) |
| **Ctrl + j** | new tab (was Ctrl + T) |
| **F2** | rename |
| **F3** | split view (two folders side by side); **F6** switches side |
| **F4** | terminal here |
| **F8** / space | preview pane / quick preview |
| **F9** | sidebar |
| Delete / Shift + Delete | to Trash / delete for good |
| **Ctrl + ,** | settings (keys too: Settings → Keybinds) |
| **F1** | every key |

It opens in **Columns** view: folders side by side, so Ctrl + e and Ctrl + d
walk left and right like yazi. Ctrl + 1 / 2 / 3 switch to grid, list,
columns.

The kit's drives (`/drives/…`, see [niri.md](niri.md)) and USB sticks show in
the sidebar.

## Where things are

- The kit's settings: `~/.config/luciole/config.toml`. `gnc-update` refreshes
  it; Luciole never writes it.
- Your own changes from Luciole's Settings: `~/.config/luciole/settings.toml`.
  They win over the kit's file and are kept.
- If a Luciole version doesn't accept one of the kit's keys, the update leaves
  the keys out (Luciole's defaults, F1 lists them) and says so.
- Colours: Noctalia writes `~/.config/luciole/colors.toml` when its Luciole
  template is on (Noctalia's settings, Mod + PgDn: look for Templates under
  the colour scheme). Without it Luciole uses its own dark palette.
- Open / Save windows: `~/.config/xdg-desktop-portal/niri-portals.conf`
  (`FileChooser=luciole;gtk;`). A dialog doesn't open?
  `systemctl --user restart xdg-desktop-portal`, then try again.

## Installing

Luciole comes from Fyra Labs' Terra repository (on Ultramarine it's already
there; elsewhere the kit's `terra.repo` lets only the Noctalia packages
through). Setup, the ISO and `gnc-update kit` install it.
