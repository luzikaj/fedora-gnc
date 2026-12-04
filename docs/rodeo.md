# rodeo

Two panels like Midnight Commander, with Vim-style keys, a preview, a file
finder and git colours: `rodeo` in a terminal. The kit sets its keys to e h t d
and adds Midnight Commander's F-keys, so mc and rodeo work alike.

When it starts, rodeo shows a box listing the keys the kit changed ("'h' was
left pane, now down" …). That is rodeo being careful, not an error: **Esc**
closes it.

| Keys | What |
|---|---|
| **h / t** (↓ / ↑) | down / up |
| **e / d** | left panel / right panel; **F12** or Tab switches |
| **g / G** | first / last entry |
| **Enter** | open the folder, or the file in nvim (PDFs in zathura) |
| **Backspace** | up one folder |
| **Space** or **F3** | preview (images, archives, PDFs as text, code) |
| **F4** | open / edit |
| **x**, **\***, Ctrl + a | mark one / by pattern / all |
| **F5** / **Y** | copy to the other panel |
| **F6** / **M** | move to the other panel |
| **y** then **p** / **P** | yank, then paste a copy / move it here |
| **F2** / **r** | rename; **R** renames many (regex or numbers) |
| **F7** / **a** | new file, or folder with a `/` at the end |
| **F8**, **Delete**, **k k** | to the trash (`:trash` browses it) |
| **/** | find files below here; Ctrl + g searches inside files |
| Ctrl + f | filter this panel |
| **j** | tree view on / off (rodeo's own `t`) |
| **b / B** | bookmark / list bookmarks (1–9 jump) |
| **S** | folder sizes |
| Ctrl + h | hidden files |
| **:** | commands (`:cd`, `:term lazygit`, `:theme`, …) |
| **F1** or **?** | every key, as bound right now |
| **F10** or **q** | quit |

USB sticks: `:cd /run/media/<you>` (or bookmark that folder with `b`).

Settings: `~/.config/rodeo/config.toml`, kept up to date by `gnc-update` (your
previous copy is saved next to it as `config.toml.bak.*`). Themes:
`:theme <name>`. rodeo itself is updated by `gnc-update` too (its own updater
is off, the program belongs to its .rpm).
