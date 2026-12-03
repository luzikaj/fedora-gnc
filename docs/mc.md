# Midnight Commander (mc)

Two panels side by side like Norton Commander: `mc` in the terminal. Almost
everything is on the F-keys, which suit one hand:

| Keys | What |
|---|---|
| **F12** | switch to the other panel (kit's key; Tab and Ctrl + i too) |
| ↑ / ↓, PgUp / PgDn, Home / End | move in the panel |
| **Enter** | open the folder / run or open the file |
| **F3** | view the file |
| **F4** | edit it in **nvim** (the kit sets `$EDITOR`; `:wq` back to mc) |
| **F5** | copy to the other panel |
| **F6** | move or rename |
| **F7** | new folder |
| **F8** | delete |
| **Insert** | mark a file (then F5 / F6 / F8 work on all marked) |
| **F9** | menu (sorting, hidden files, connect to a server, …) |
| **F10** | quit (in the folder you were in only with `mc -P`; see below) |
| **Ctrl + o** | show the terminal behind mc (again: back) |
| **Ctrl + u** | swap the panels |
| **Alt + .** | show / hide hidden files |
| **Ctrl + r** | reread the folder |

Typing letters goes to the command line at the bottom (Enter runs it in the
current folder). Right Ctrl is sticky in the kit, so Ctrl + o / u / r are one
key after another.

Settings: `~/.config/mc/ini` (mc saves its menus' choices there; the kit only
creates it, with F4 = nvim) and `~/.config/mc/mc.keymap` (the kit's keys,
kept up to date by `gnc-update`). The two-panel copy of files between machines
also works over SSH: F9 → Left / Right → Shell link.
