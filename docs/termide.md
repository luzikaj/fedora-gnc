# termide

A whole workspace in one terminal window: an editor (with language servers
and a debugger), a two-panel file manager, terminals, git, a database viewer
and an AI agent panel, side by side. Start it with `termide` (in a folder:
`termide .`).

termide's own panel shortcuts use **Alt + a letter**, which needs the left
Alt. The kit adds the same actions on **Ctrl + an F-key** (Right Ctrl is
sticky: tap it, then the F-key), and **Ctrl + p** reaches every action by name.

## Panels (the kit's keys)

| Keys | What |
|---|---|
| **Ctrl + p** | command palette: type what you want (every action) |
| **F9** | menu |
| **Ctrl + PgUp / PgDn** | column left / right |
| **Ctrl + F5 / F6** | panel up / down in a column |
| **Ctrl + F1** | new file manager |
| **Ctrl + F2** | new terminal |
| **Ctrl + F3** | new editor |
| **Ctrl + F4** | git status |
| **Ctrl + F7** | agent panel |
| **Ctrl + F9** | projects |
| **Ctrl + F11** | this panel full screen |
| **Ctrl + F12** | settings |
| **F10** | close the panel |
| **F11** | stack / unstack panels |
| **Shift + F10** | the panel's own menu |
| **Ctrl + F10** | quit |
| **F1** | help: every key, as bound right now |

## File manager (like Midnight Commander)

| Keys | What |
|---|---|
| ↑ / ↓, PgUp / PgDn, Home / End | move |
| **Enter** / **Backspace** | open / up one folder |
| **Insert** | mark a file |
| **F2** rename · **F3** view · **F4** edit · **F5** copy · **F6** move · **F7** new folder · **F8** delete | |
| **Space** | info (sizes, permissions) |
| **Ctrl + f** | find by name · **Ctrl + g** go to a path |
| **.** | hidden files |

## Editor

Ctrl keys like most editors (sticky Right Ctrl makes them one key after
another): **Ctrl + s** save, **Ctrl + z / y** undo / redo, **Ctrl + f**
find, **F3** next match, **F12** go to definition, **F4** rename symbol,
**F5** debug. For longer editing, nvim stays the kit's main editor.

## Settings

`~/.config/termide/config.toml` holds the kit's keys (created once by the
kit; termide adds your own Settings changes to it). Change keys in Settings
(**Ctrl + F12**) → Keybindings. termide itself is updated by `gnc-update`.

Source: [termide](https://termide.github.io) ·
[its key list](https://github.com/termide/termide/blob/main/doc/en/keybindings.md).
