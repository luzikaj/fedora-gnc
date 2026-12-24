# One-Handed Fedora Remix: keyboard shortcut guides

One-Handed Fedora Remix is set up to be used with **one hand, the right one**. Every tool
that has its own shortcuts follows the same idea:

- **`e h t d` = left, down, up, right** (the right hand's resting keys)
- the row above (`o r s u`) **moves** things in the same directions
- one modifier plus one key; **no Shift** in the window manager
- the keys a normal layout keeps under the left hand are re-placed under the right

| Guide | What it covers |
|---|---|
| [Keyboard](keyboard.md) | The layout, Mod key, Polish letters, sticky Ctrl/Shift, the key map |
| [niri (desktop)](niri.md) | Windows, workspaces, monitors, launcher, panels, screenshots, audio |
| [Login screen](login.md) | the kit's login screen, or the one your system had (`gnc-login`); the boot screen (`gnc-bootscreen`) |
| [Speech Note (voice)](speech-note.md) | Dictation into any window, reading text aloud |
| [LazyVim (Neovim)](lazyvim.md) | Editor keys |
| [Zed](zed.md) | Editor keys (Helix mode), matching LazyVim |
| [Helix](helix.md) | The Helix editor (`hx`), the same keys as Zed |
| [Learning Rust](rust-learn.md) | A 12-lesson course in the kit's toolchain: build `liczby`, a numerology command, with bacon and your editor |
| [Rust](rust.md) | `gnc-rust install`: rustup, rust-analyzer in LazyVim / Helix / Fresh / Zed, bacon beside the editor (F-keys), mold |
| [Excalidraw](excalidraw.md) | Whiteboard with a hand-drawn look, in its own window (launcher: "excal"); in Obsidian with `gnc-obsidian excalidraw` |
| [Lorien](lorien.md) | Infinite canvas for drawing and handwritten notes (launcher: "lorien") |
| [Dictation](dictation.md) | Mod + c: Voxtype (Whisper, offline) types what you say, Polish or English |
| [DaVinci Resolve](resolve.md) | `gnc-resolve install`: the video editor, with the libraries and fixes Fedora needs |
| [Passenger](passenger.md) | C# / .NET IDE like Visual Studio (`passenger-ide`); F-keys to run, debug, step |
| [TickTick](ticktick.md) | To-do lists (from the launcher), synced and shared, Android app; moving from Microsoft To Do |
| [Geany](geany.md) | light GTK IDE; its Alt shortcuts moved to Ctrl |
| [Ghostty and fish (terminal)](ghostty-fish.md) | Copy/paste, shell shortcuts, autosuggestions |
| [yazi (files)](yazi.md) | The file manager (`y` in the terminal), moved with e h t d; F3 two panes |
| [Midnight Commander](mc.md) | Two panels like Norton Commander (`mc`), F-keys; F12 switches panels |
| [tmux](tmux.md) | panes and sessions in the terminal: prefix Ctrl + Space, then e h t d, v / s split |
| [swayimg](swayimg.md) | pictures: e / d previous / next, t / h zoom, Mod + F3 screenshots gallery |
| [Luciole](luciole.md) | Noctalia's file manager (Mod + F6) and Open / Save windows; Ctrl + e / d up / into a folder |
| [termide](termide.md) | Editor, two-panel file manager, terminals and git in one terminal window; panel keys on Ctrl + F-keys |
| [rodeo](rodeo.md) | Two panels with Vim-style keys (`rodeo`), set to e h t d plus mc's F-keys |
| [zathura (PDFs)](zathura.md) | The PDF viewer, scrolled with e h t d |
| [lfk (Kubernetes)](lfk.md) | Clusters and resources in columns, moved with e h t d |
| [k9s (Kubernetes)](k9s.md) | Right-hand replacements for k9s's left-hand actions |
| [Welcome window](welcome.md) | The installer and first-steps checklist |
| [Passwords (KeePassXC)](keepassxc.md) | The password manager (Mod + F7): copy, search, lock, browser fill-in |
| [VPN (OpenConnect)](vpn.md) | Cisco AnyConnect and other VPNs through NetworkManager |
| [Virtual machines](virtualization.md) | virt-manager (KVM): keys, 3D guests, keyboard inside guests |
| [niri Dojo](dojo.md) | Hands-on niri lessons that check each step live (two screens / laptop) |
| [Learning](learn.md) | Every tutorial in one menu (`gnc-learn`): key trainer, niri Dojo, Neovim tutor, cheat sheets |
| [Commands](commands.md) | Every `gnc-*` command (and installer): what it does, its keys, sudo or not, full help |
| [Packages](packages.md) | Every package the kit adds or removes, and where it comes from |
| [Snapshots](snapshots.md) | Undo a bad update or get back a deleted file (system before/after every dnf run, home hourly) |

**Offline:** every guide here is also on your machine, in
`~/Documents/Fedora-GNC-docs` (from the install, kept current by `gnc-update`);
`gnc-learn docs` (or `g` in `gnc-learn`) opens the folder.

**Learning the system:** everything is in one menu, `gnc-learn` ([learn.md](learn.md)): the
[interactive key trainer](../files/learn/trainer.html), the **niri Dojo** ([dojo.md](dojo.md)), the
Neovim tutor, [printable cheat sheets](../files/learn/cheat-sheets.pdf) (one A4 page per week, with
a daily drill checklist) and the niri tutorial.

## How keys are written here

Shortcuts are named by the **letter the layout types** (right-handed Dvorak),
not by what is printed on the keycap. Where it helps, the **QWERTY keycap**
it sits on is shown in brackets, e.g. `e` [G].

- **Mod** = hold **Right Alt** (or the Win key).
- `Ctrl` + key can be typed as **tap Right Ctrl, then the key** (sticky Ctrl);
  the same goes for Shift with Right Shift.

## The right-hand key map

What each key types on right-handed Dvorak (`dvorak_r_pl`), right half of
the keyboard:

| Row | QWERTY keycaps → what they type |
|---|---|
| Numbers | `5`→j `6`→l `7`→m `8`→f `9`→p `0`→/ `-`→[ `=`→] |
| Top | `T`→o `Y`→r `U`→s `I`→u `O`→y `P`→b `[`→; `]`→= |
| Home | `G`→**e** `H`→**h** `J`→**t** `K`→**d** `L`→c `;`→k `'`→- |
| Bottom | `B`→i `N`→n `M`→w `,`→v `.`→g `/`→' |

```
        l  m  f  p  /  [  ]        numbers: sizes and panels
      o  r  s  u  y  b  ;  =       top row: MOVE  (o r s u)
      e  h  t  d  c  k  -          home row: GO   (e h t d)
      i  n  w  v  g  '             bottom row: workspaces, launcher
```

The full layout, including the left half, is in [Keyboard](keyboard.md).

Everything here comes straight from the config files in the kit
(`files/`), so if you change a shortcut there, update its guide too.
