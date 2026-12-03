# PDFs: zathura

PDFs open in **zathura**, a small viewer driven from the keyboard, with the
kit's directions. Double-click a PDF in Thunar, `zathura file.pdf` in the
terminal, or Enter on it in yazi.

| Keys | What |
|---|---|
| **h / t** | scroll down / up |
| **e / d** | scroll left / right |
| **H / T** (Shift) | next / previous page (also Space / Shift + Space, PgDn / PgUp) |
| **gg / G** | first / last page; `5G` = page 5 |
| **/** text, **n / N** | search, next / previous hit |
| **+ / -**, **=** | zoom in / out, back to 100 % |
| **a / s** | fit the whole page / the page width |
| **k** | two pages side by side (zathura's own `d`) |
| **Tab** | table of contents (h / t move, d opens, e closes, Enter goes) |
| **f** | follow a link: shows numbers, type one |
| **Ctrl + r** | dark pages (again: normal) |
| **r** | rotate |
| **F11** | fullscreen |
| **R** | reload the file |
| **q** | quit |

Select text with the mouse: it goes to the clipboard (Ctrl + V pastes it).

Settings: `~/.config/zathura/zathurarc` (the kit's update puts its version
there). Thunar and other apps open PDFs with zathura because the kit sets it
as the default in `/etc/xdg/mimeapps.list`; to pick another app for you only:
`xdg-mime default <app>.desktop application/pdf`.
