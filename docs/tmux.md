# tmux: panes and sessions in the terminal

tmux splits one terminal into panes and windows, and keeps them running when
you close the terminal or log out of an SSH connection (`tmux attach` brings
everything back). Start it with `tmux`, or `tmux new -s work` for a named
session.

## Keys

Every tmux key starts with the **prefix: Ctrl + Space**. With sticky keys:
tap Right Ctrl, then Space, then the key. A yellow **PREFIX** in the status
bar shows tmux is waiting for that key.

| Prefix, then | Does |
|---|---|
| `e` `h` `t` `d` | go to the pane left / down / up / right |
| `E` `H` `T` `D` | make the pane bigger that way (press again to grow more) |
| `v` / `s` | split side by side / one above the other |
| `x` | close the pane (asks first) |
| `z` | zoom the pane to full size and back |
| `c` | new window (in the same folder) |
| `n` / `w` | next / previous window; `1` … `9` by number |
| `a` | every session and window, to pick from |
| `y` | copy mode (below) |
| `q` | detach: tmux keeps running, `tmux attach` comes back |
| `r` | reload the config |

The mouse works too: click a pane, drag a border, scroll back, drag to select
(it's copied when you let go).

## Copy mode

Prefix, then `y`. Move with **e h t d** (`l` to the end of a word, PgUp /
PgDn a page, `/` search), `v` starts selecting (`V` whole lines), `y` copies
to the clipboard and leaves. `q` leaves without copying.

## Where things are

- `~/.config/tmux/tmux.conf`: the kit's settings; `gnc-update` refreshes it.
- `~/.config/tmux/local.conf`: your own additions, read last, never replaced.
- An old `~/.tmux.conf` wins over both: tmux reads only the first it finds,
  so move anything you want from it into `local.conf` and delete it.

Colours are Dracula, the same as Ghostty.
