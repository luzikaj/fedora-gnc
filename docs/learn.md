# Learning: every tutorial in one place

All the practice material lives in one menu, **`gnc-learn`**. The kit installs
it for every user on every machine (setup, ISO and update), in
`/usr/local/share/onehand/learn`, so you can practise the same way whichever
computer you're on.

Start it from the launcher (Mod + ', **One-Handed Learning**), from the Welcome
window (The one-handed keys → Enter), or in a terminal:

| Key in the menu | Command | What it is |
|---|---|---|
| `t` | `gnc-learn trainer` | **Key trainer** in the browser: 4 weeks of drills (keyboard, niri, files + terminal, editor), with your progress |
| `d` | `gnc-learn dojo` | **niri Dojo**: live lessons that watch niri and tick off each step, ~5 min ([dojo.md](dojo.md)); `--solo`, `--from N` work too |
| `n` | `gnc-learn nvim` | **Neovim tutor** (Polish), in the style of vimtutor, for LazyVim with your keys: 11 lessons and a final |
| `r` | `gnc-learn nvim --new` | the Neovim tutor from lesson 1 again |
| `x` | `gnc-learn helix` | **Helix tutor**, the same idea for Helix (`hx`) with your keys: 12 lessons (select first, then act; many cursors) and a final |
| `X` | `gnc-learn helix --new` | the Helix tutor from lesson 1 again |
| `s` | `gnc-learn sheets` | **cheat sheets**: one printable A4 page per week, with a daily drill checklist (PDF) |
| `p` | `gnc-learn niri` | the full **niri tutorial** (PDF) |
| `u` | `gnc-learn rust` | **Learning Rust**: 12 lessons building a small numerology command with bacon and your editor ([rust-learn.md](rust-learn.md)); after `gnc-rust install` |
| `g` | `gnc-learn docs` | **the guides**: every doc of the kit (keys of each app), in `~/Documents/Fedora-GNC-docs`; opens the folder |
| | `gnc-learn where` | where the files are |

Mod + Insert still shows every shortcut at any time.

## The Neovim tutor

You practise **on the tutor file itself**: lines marked `--->` are to be fixed
with the keys the lesson teaches (e h t d to move, `k` delete, `j` till,
`l` word end, Ctrl+t to leave insert mode, LazyVim's Space menus).

- The first `gnc-learn nvim` copies the tutor to
  `~/.local/share/onehand/nvim-tutor.txt`; that's your copy. Save with `:w`
  and the next `gnc-learn nvim` carries on where you left off.
- `gnc-learn nvim --new` starts over; your previous copy is kept as
  `nvim-tutor.txt.old`.
- It opens in `~/.config/nvim`, so Space f f in lesson 10 lists your
  LazyVim config files.
- Lesson 5 is the important one: after an operator (`k`, `c`, `y`) your keys
  are still motions, so `cl` is the old `ce` and `kh` deletes two lines.

## Changing the material

| File in the repo | Made by |
|---|---|
| `files/learn/trainer.html`, `files/learn/cheat-sheets.pdf` | `tools/learn/build.py` from `tools/learn/drills.json` (run it after changing shortcuts) |
| `files/learn/nvim-tutor.txt` | edited by hand: keep it in step with `files/nvim/lua/config/keymaps.lua` |
| `files/learn/niri-tutorial.pdf` | the niri guide |
| `files/bin/gnc-dojo`, `gnc-dojo-solo` | the Dojo lessons |

New files in `files/learn/` also go into `SYSTEM_FILES` in `fedora-setup.sh`
and the `put` list in `update/update.sh`.
