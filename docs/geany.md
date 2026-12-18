# Geany

[Geany](https://www.geany.org) is a small, fast GTK IDE: tabs, a symbol list,
syntax highlighting for most languages, and build / run from the F-keys. Start
it from the launcher (Mod + ', "Geany") or with `geany` in a terminal; it opens
on the `code` workspace.

Unlike LazyVim, Zed and Helix, Geany isn't modal: arrows move, Ctrl + a letter
does the rest. That suits one hand well: **tap Right Ctrl** (it's sticky),
then the letter. The F-keys and the nav cluster need no modifier at all.

**Alt is the exception.** Right Alt is your Mod key (niri) and the Polish
letters, so the kit moves every Geany shortcut that needs Alt to Ctrl (+ Shift).
Everything else is Geany's default.

## Moved from Alt (the kit's changes)

| Key | Action | Geany's default |
|---|---|---|
| Ctrl + `[` / `]` | back / forward to where you jumped from | Alt + ← / → |
| Ctrl + Shift + ↑ / ↓ | move the line(s) up / down | Alt + PgUp / PgDn |
| Ctrl + ↑ / ↓ | scroll by one line, cursor stays | Alt + ↑ / ↓ |
| Ctrl + Shift + a | select the current line(s) | Alt + Shift + l |
| Ctrl + Shift + p | preferences | Ctrl + Alt + p |
| Ctrl + Shift + n | reopen the tab you just closed | (none) |
| F3 | show / hide the sidebar (files, symbols) | (none) |
| F12 | show / hide the message window (build output) | (none) |

## Geany's own keys worth knowing

| Key | Action |
|---|---|
| Ctrl + s / Ctrl + Shift + s | save / save all |
| Ctrl + o / Ctrl + n / Ctrl + w | open / new / close tab |
| Ctrl + PgUp / PgDn | previous / next tab |
| Ctrl + Tab | last used tab |
| Ctrl + f / Ctrl + g / Ctrl + Shift + g | find / next / previous |
| Ctrl + h | replace |
| Ctrl + Shift + f | find in files |
| Ctrl + l | go to line |
| Ctrl + t / Ctrl + Shift + t | go to definition / declaration |
| Ctrl + Shift + e | find usages |
| Ctrl + b | matching bracket |
| Ctrl + e | comment / uncomment the line(s) |
| Ctrl + d | duplicate line or selection |
| Ctrl + k | delete the line(s) |
| Ctrl + i / Ctrl + u | indent / unindent |
| Ctrl + Space | complete the word |
| Ctrl + m, Ctrl + . / , | set a marker, next / previous marker |
| Ctrl + z / Ctrl + y | undo / redo |
| F5 / F8 / F9 | run / compile / build |
| F2 / F4 / F6 / F7 | go to the editor / terminal / scribble / search bar |
| F11 | fullscreen |

Letters are your Dvorak keycaps (Ctrl + s is the key labelled s on the
layout, wherever it sits).

## Changing keys

Edit → Preferences (Ctrl + Shift + p) → Keybindings, or edit
`~/.config/geany/keybindings.conf` while Geany is closed (the kit's copy is
`files/geany/keybindings.conf`). Geany rewrites that file with every binding
when it saves your changes.

## Where it comes from

`geany` from Fedora's own repository. It replaced Rune (an IDE around Helix);
the update removes Rune from machines that had it (wherever it was installed, and as the default for text files) and leaves its settings in
`~/.rune` (delete that folder if you like).
