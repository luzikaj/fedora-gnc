# Ghostty and fish: the terminal

**Mod + Enter** opens Ghostty. Inside it runs the **fish** shell; your login
shell stays bash, so scripts and the text console are unaffected.

Config: `~/.config/ghostty/config` and `~/.config/fish/conf.d/onehand.fish`.

## Colours

Dracula's colours on a near-black background, for strong contrast: white text
on `#101116`, about 18 : 1. `minimum-contrast = 4.5` brightens any text that
would still be too faint (grey hints, comments), so nothing drops below the
usual accessibility level. Want another look? In `~/.config/ghostty/config`
delete the colour lines and add `theme = <name>`; `ghostty +list-themes` shows
every built-in theme with a preview. After saving, Ctrl+Shift+, reloads the
config (or open a new window).

## Finding files on every disk

`gnc-search` lists every file in your home folder, on each `/drives/…` disk,
on USB sticks and in `/mnt`; type part of a name and the list narrows at once
(fzf; the words don't have to be in order).

```
gnc-search                 # everything, then type
gnc-search faktura 2026    # start with these words already typed
gnc-search -t "umowa"      # inside files: every line with the text
gnc-search -d /drives/mars # only on one disk or folder
gnc-search -a              # the whole system too (/usr, /etc …); -H hidden files
```

| Key | Does |
|---|---|
| arrows, PgUp / PgDn | move in the list |
| Enter | open it: text in your editor (with `-t` at that line), the rest in its app |
| F2 | show it in the file manager |
| F3 | copy its path |
| F4 | print the path and quit: `cd (dirname (gnc-search))` |
| F5 | open it in the editor |
| F8 | preview on / off |
| Esc | quit |

`.git`, `node_modules`, caches and the Trash are skipped.

## Typing shortcuts (fish)

`cd..`, `cd/home/git` and `cd~/x` without the space are fixed as you press
Space or Enter (they become `cd ..`, `cd /home/git`, `cd ~/x`). In fish a path
alone also works: `..` goes up, `/home/git` goes there, `zi` picks a folder.

## Copy and paste without Shift

| Key | Action |
|---|---|
| `Ctrl+C` | **copy** when text is selected; with nothing selected it still stops the running program, as usual |
| `Ctrl+V` | **paste** |
| select text with the mouse | copies it too, so a middle-click pastes it |

With sticky keys, that's **tap Right Ctrl, then `c`** (keycap [L]) or `v`
(keycap [,]).

## fish: typing less

fish suggests the rest of a command in grey as you type, from your history
and the files around you.

| Key | Action |
|---|---|
| → (right arrow) or `Ctrl+F` | accept the whole suggestion |
| `Alt+→` | accept one word of it |
| Tab | complete; Tab again shows a menu |

### Jumping to folders (zoxide)

| Command | Action |
|---|---|
| `z NAME` | jump to a folder you've used before whose path contains NAME (`z proj`) |
| `zi` | pick one of your folders from a list |

### Searching (fzf)

| Key | Action |
|---|---|
| `Ctrl+R` | search your command history |
| `Ctrl+T` | pick a file, insert its path |
| `Alt+C` | pick a folder below this one and go there |

### Short commands

| Type | Becomes |
|---|---|
| `v` | `nvim` (LazyVim) |
| `g` | `git` |
| `lg` | `lazygit` |
| `k` | `kubectl` |

These are fish abbreviations: they expand when you press Space or Enter, so
the history shows the full command.

Neovim is also set as `$EDITOR` (git commit messages, `sudoedit` …).

### System summary (fastfetch)

`fastfetch` prints your system at a glance next to the kit's logo: Fedora
release, **kit version**, kernel, desktop (niri), shell, screens, CPU,
GPU, memory, disk, and the battery on the laptop. In Ghostty the logo is the
real picture; in foot and the text console it's drawn with coloured blocks.
Settings: `~/.config/fastfetch/config.jsonc` (the kit's update replaces it).
Changed the logo picture and still see the old one: `rm -rf ~/.cache/fastfetch/images` (kit updates do this for you).

### The prompt (Starship)

```
andrzej@ultramarine in ~/git/fedora-gnc (main) *+↑1 +12 -3 ⎈ prod-cluster (default)   20:04:31
sudo ❯
```

| Part | Shows |
|---|---|
| `andrzej@ultramarine` | you and the machine (red if you're root) |
| `in ~/git/fedora-gnc` | the full path of the folder you're in (`~` = your home folder) |
| `(main)` | the git branch |
| `* + ? - » ≡ !` | changed, staged, untracked, deleted, renamed files; a stash; a conflict |
| `↑1` / `↓2` | commits not pushed yet / not pulled yet |
| `+12 -3` | lines added / removed since the last commit |
| `⎈ prod-cluster (default)` | the current Kubernetes context and namespace (`kubectl config use-context …`) |
| right side | the time |
| `took 12s`, `✗ 1` | only when a command took over 2 s / failed |
| `bat 18%` | laptop only, when the battery is at 30 % or less (red at 15 %); `⚡` = charging |
| `sudo` | before the arrow: sudo still remembers your password (the next `sudo` won't ask; `sudo -k` forgets it) |
| `❯` | green; red after a failed command |

Settings: `~/.config/starship.toml` (the kit's update replaces it; to keep your
own version, copy it elsewhere and add `set -gx STARSHIP_CONFIG ~/my-starship.toml`
to `~/.config/fish/config.fish`). `starship explain` shows what each part is.
Without Starship installed, fish's own prompt stays.

## Other terminals

**foot** is a lightweight backup that works without 3D graphics. If Ghostty
can't start (for example in a virtual machine), **Mod + Enter opens foot
instead**, automatically, for the rest of that login. foot also runs fish and
pastes with Ctrl+V; copying there is Ctrl+Shift+C (tap Right Ctrl, then Right
Shift, then `c`). The Welcome window uses foot too.

## Changing it

- Ghostty keys: add `keybind = KEYS=ACTION` lines to `~/.config/ghostty/config`;
  `ghostty +list-keybinds --default` lists the built-in ones.
- fish: add abbreviations to `~/.config/fish/conf.d/onehand.fish`, e.g.
  `abbr -a dc docker compose`.
