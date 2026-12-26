# Changelog

Newest first. Note what changed and why; the ISO name carries the build date.

## 2026-12-26
- `gnc-monitors` reads your `~/.config/environment.d/*.conf` itself, so a
  setting such as `ONEHAND_SECOND_ROTATE=90` works at once and survives
  `gnc-update` (it used to apply only after logging in again, and the
  update's run turned a portrait BenQ back to landscape).
- Docker comes with the kit: Fedora's packages (moby-engine, docker-compose,
  docker-buildx), started on first use. `sudo docker …`, or
  `sudo usermod -aG docker $USER` and log in again to run it without sudo.

## 2026-12-24
- Dictation is now **Voxtype** (Whisper, offline): Mod + c starts, Mod + c
  again or Mod + i stops and types the text in, Polish or English. Better
  recognition and the text appears at once (Speech Note recognised less and
  was slow to type). New `gnc-dictate` (status / install / undo); setup and
  `gnc-update` install Voxtype's signed RPM, the "small" model and its
  service. Speech Note keeps reading aloud (Mod + a / x). docs/dictation.md.
- New: **Excalidraw** (whiteboard, hand-drawn look) in its own window, from the
  launcher ("excal") or `excalidraw`. It has no Linux app, so it's
  excalidraw.com as an app window (Chrome, else Brave / Chromium). docs/excalidraw.md.
- New `gnc-obsidian excalidraw`: the Excalidraw plugin for Obsidian, into every
  vault (or the ones you name), turned on. `gnc-obsidian` lists your vaults.
- New: **Lorien**, an infinite canvas for drawing and handwritten notes
  (launcher: "lorien"). Release 0.6.0 into /opt/lorien, checked against a
  pinned sha256. docs/lorien.md.

## 2026-12-23
- New `gnc-steam`: Steam on demand. `gnc-steam` shows what's there,
  `gnc-steam install` puts in Steam (RPM Fusion), the 32-bit graphics libraries
  and xwayland-satellite, and runs `gnc-nvidia install` first on an NVIDIA card
  without NVIDIA's driver. See docs/niri.md, "Steam".
- New `gnc-resolve`: DaVinci Resolve (free or Studio) on demand. Download it
  from Blackmagic, then `gnc-resolve install`: Fedora's libraries, Resolve's
  installer without its Rocky Linux package check, Fedora's GLib instead of
  Resolve's older one, Python 3.11 beside Fedora's, and a launcher entry that
  starts it on X11. `gnc-resolve` shows what's missing, `fix` repairs an
  installed one, `undo` uninstalls it. See docs/resolve.md.

## 2026-12-22
- yazi: `g m` goes to the internal drives (/drives), `g u` to USB sticks and
  other plugged-in disks (/run/media).

## 2026-12-21
- New: **Disks** (gnome-disk-utility), a simple partition manager: format,
  resize, create / delete partitions, mount, SMART health. Launcher: "disks".
  In the terminal: `sudo cfdisk /dev/…` (already installed). docs/niri.md,
  "Partitions: Disks".

## 2026-12-20
- New: **TickTick**, to-do lists, from the launcher (Flatpak; no shortcut): synced through
  TickTick's cloud, shared lists, Android app; the free plan covers a list
  shared with one person. docs/ticktick.md covers moving lists from Microsoft
  To Do, which Microsoft retires in June 2027. (Planify, added earlier today,
  is replaced: it can't sync with TickTick; remove it with
  `flatpak uninstall io.github.alainm23.planify` if you installed it.)
- Wallpaper "Tabs · panes": tmux basics first — `tmux` to start, `tmux a` to
  go back to it, then panes, splits, windows and zoom / close / leave
  (prefix z, x, q); Ghostty's tabs in one row.
- Portrait cheat-sheet wallpaper for a screen turned on its side:
  `onehanded-remix-portrait-1440x2560.png` and `-1080x1920.png` in
  ~/Pictures/Wallpapers (same content, the halves stacked).
- `gnc-monitors`: `ONEHAND_SECOND_ROTATE=90` (or 270) turns the second
  screen's picture and places the screens for its portrait size. See
  docs/niri.md, "Second screen turned on its side".

## 2026-12-18
- `gnc-update` removes Rune wherever it is, not only the kit's old copy in
  /opt/rune: Rune's own install in your home folder, an RPM or a Flatpak,
  their launcher entries, and "open with Rune" defaults for text files (Rune
  kept showing up, ticked, in Open With). Only entries named exactly "Rune".

## 2026-12-16
- New: **Passenger**, a free C# / .NET IDE like Visual Studio (solution
  explorer, debugger, NuGet, git), on the kit's .NET 10 SDK. Installed for you
  in `~/.local/opt/passenger` from its latest release (checksum-verified);
  start it from the launcher or with `passenger-ide [folder or .sln]`. It
  updates itself. Visual Studio keys (F5 run, F9 breakpoint, F10 / F11 step,
  F12 definition). See docs/passenger.md.

## 2026-12-15
- tmux for the right hand (`~/.config/tmux/tmux.conf`): prefix Ctrl + Space
  (sticky), then e h t d between panes, E H T D to resize, v / s split, c / n / w
  windows, z zoom, a pick, y copy mode with e h t d, q detach; mouse on,
  windows from 1, Dracula colours. Your own additions: `local.conf`. The
  wallpaper's bottom-right box is now "Tabs · panes" (Ghostty and tmux).
  See docs/tmux.md.
- Wallpaper: the bottom-right box shows Ghostty's tab keys (new, next /
  previous, close, go to 1…9, and niri's own tabs) instead of the screens
  sketch; the second-screen keys stay in "Workspaces · Monitors".

## 2026-12-14
- niri: **Mod + Shift + e / d** moves the column all the way to the left / right
  edge (first / last in the workspace). The kit's first Shift shortcuts: tap
  Right Shift (sticky), then Mod + e or d. Wallpaper, trainer and docs follow.
- `gnc-update` now installs the keyboard layout file
  `/etc/xkb/symbols/dvorak_r_pl` too (only the first setup did, so
  `gnc-keyboard-check` kept finding it missing).
- `gnc-drives` fix: Windows on an older MBR disk ("System Reserved" boot
  partition, in any language, a bootable NTFS partition or a hidden recovery
  one) is now recognised and left alone. It had been mounted like a data
  disk. `gnc-drives auto` takes out such entries an earlier run added.
- New `gnc-search`: find any file on every disk by typing part of its name
  (fzf over your home, /drives, USB sticks, /mnt); `-t TEXT` searches inside
  files and opens the editor at the line. F-keys: F2 show in folder, F3 copy
  path, F4 print path, F5 editor, F8 preview. See docs/ghostty-fish.md.
- New `gnc-storage`: how full every disk and USB stick is, in one table (size,
  used, free, a coloured bar), with tips when one is almost full. Plus `duf`
  and `gdu` (folder-by-folder usage, a TUI). See docs/niri.md.
- Ghostty: Dracula colours on a near-black background (`#101116`, white
  text about 18 : 1) instead of the grey default, and `minimum-contrast = 4.5`
  so faint text (hints, comments) is brightened. See docs/ghostty-fish.md.
- `gnc-learn`: the menu item is "Docs" (was "Guides").

## 2026-12-13
- New Helix tutor with your keys: `gnc-learn helix` (or `x` in the menu;
  `--new` / `X` starts over). 12 lessons in the file itself: e h t d, select
  then act, `x` lines, `c`, `f` / `j`, match mode, search, many cursors,
  the Space menu and splits, code actions, and a final exercise.
- New `gnc-rust`: Rust on demand. `gnc-rust install` puts in rustup (stable
  with rust-analyzer, clippy, rustfmt, rust-src), mold, lldb and just from
  Fedora, bacon and cargo-nextest; sets clippy as Helix's check, turns on
  LazyVim's Rust extra, links with mold, puts ~/.cargo/bin on the PATH, and
  gives bacon right-hand keys (h / t scroll, F6 check, F7 clippy, F8 tests,
  F9 run). It only adds what's missing and never overwrites your files.
  `gnc-rust here` opens bacon in a column next to the editor; `gnc-rust update`
  updates the toolchain and tools. See docs/rust.md.
- New guide docs/rust-learn.md: a 12-lesson Rust course in the kit's
  toolchain (bacon F-keys, LazyVim / Helix / Fresh keys), building `liczby`,
  a numerology command. `gnc-learn rust` (or `u` in its menu) opens it.

## 2026-12-09
- `gnc-lock daemon` sets `org.gnome.desktop.screensaver lock-enabled` to match
  the automatic lock (true while it's on, false with `ONEHAND_LOCK_MINUTES=0`),
  so apps that read it, like Chrome's device-trust screen-lock signal, see the
  real state on niri.
- `gnc-update` works in GNOME (the work laptop's work session): outside niri
  it updates only the system (dnf, Flatpaks) and leaves the kit to the niri
  account; `gnc-update kit` says so instead of writing niri's configs into the
  work account. Where `gnc-work-session` is installed and GDM is the login
  screen, the update records `gdm` and never switches back to greetd.
- niri: your own settings in `~/.config/niri/local.kdl`, read last by
  `config.kdl` and never replaced by `gnc-update`. Include lines you added to
  `config.kdl` yourself (e.g. `include "work-session.kdl"` on the work
  laptop) are moved there by the update, also from the newest backup.
- yazi: two panes side by side (the split-tabs plugin), with Midnight
  Commander's F-keys: F3 on / off, F12 other pane, F5 copy, F6 move there,
  F8 big preview. Downloaded by setup, the ISO and `gnc-update kit`. See
  docs/yazi.md, "Two panes".

## 2026-12-08
- **swayimg**, a light Wayland picture viewer, is now the default for pictures
  (they used to open in ImageMagick's `display`). e / d previous / next,
  t / h zoom, F9 / F10 rotate, F11 full screen, Return gallery; **Mod + F3**
  shows the screenshots as a gallery. See docs/swayimg.md.
- Starship shows the full path of the current folder (`~/git/fedora-gnc/update`),
  no longer shortened to first letters or cut at a git repo's top.

## 2026-12-07
- The G413 TKL (and the ThinkPad) have no Scroll Lock or Pause: "pass all
  keys to the app" (VMs) is now **Mod + F5**, force-close **Mod + F4**. The
  old keys still work where they exist. Wallpaper, trainer and docs follow.
- Login screen on two screens: the Noctalia login screen showed on both but
  took the keyboard only on the BenQ. `gnc-login screen` pins it to the main
  screen (ASUS, `ONEHAND_MAIN_MONITOR`); `gnc-update` does it once by itself
  when two screens are connected; `gnc-login screen all` undoes it.
- **Luciole**, Noctalia's file manager, from Terra: **Mod + F6** (Thunar
  when it isn't installed), Columns view, Ctrl + e / d up / into a folder,
  Ctrl + h / t down / up in lists, F12 hidden files, Ctrl + j new tab. It also
  draws the Open / Save windows (`FileChooser=luciole;gtk;`) and opens
  folders. The kit's `terra.repo` now lets `luciole` through as well. See
  docs/luciole.md.

## 2026-12-06
- New `gnc-nvidia`: NVIDIA's own driver and full video codecs, on demand.
  `gnc-nvidia` shows the card and which driver it needs (current, or 580xx for
  GTX 9xx / 10xx), `gnc-nvidia install` puts in the driver, GPU video decoding
  (libva-nvidia-driver), full ffmpeg + @multimedia and niri's VRAM fix, enrols
  the signing key under Secure Boot and waits for the build;
  `gnc-nvidia codecs` does only the codecs, `gnc-nvidia undo` goes back to
  nouveau. See docs/niri.md, "NVIDIA cards and video codecs".
- Login screen: after the Ultramarine 45 upgrade the KDE login screen
  (Plasma Login) came back instead of the kit's. `gnc-login` now knows Plasma
  Login and remembers your choice (`/etc/onehand/login-choice`); when a
  system upgrade switches the login screen, `gnc-update` puts the kit's back.
- `gnc-version` checks for a newer kit through GitHub's public API too (no
  clone or `gh auth login` needed), shows the release underneath ("on
  Ultramarine 45"), and no longer ends in an error when it can't check.
- New `gnc-drives`: internal data drives (a second SSD, a data disk) mounted at
  every boot. `gnc-drives` shows what's there, `gnc-drives auto` adds them to
  `/etc/fstab` (each on a planet in `/drives`: `/drives/mars` …, always the same one
  for a drive, and in Thunar's sidebar; `nofail` + automount, backup first),
  `gnc-drives undo` takes them out. Never touched: the system disk, any disk
  with Windows on it (its own partitions or BitLocker), USB sticks, EFI, swap,
  LUKS. See docs/niri.md, "Internal drives".
- Logo headers (boot screen, wallpaper, wordmark): "niri · right hand only",
  without LazyVim.
- Boot screen: **Fedora 45 GNC** (the Fedora release, then the kit). It's part of
  the picture: for the next release, `node tools/branding-bootscreen.js 46`.
- Firefox stays off: `/etc/dnf/libdnf5.conf.d/20-onehand-no-firefox.conf`
  (excludepkgs=firefox), because an Ultramarine / Fedora version upgrade put
  it back through the desktop's package groups. The update also removes a
  Firefox that came back. Want it? Delete that file, then `sudo dnf install
  firefox`.
- The shells' messages now go to the journal (`journalctl --user -b -t
  noctalia`, `-t dms`), so if one stops, its last words are on record.
- `gnc-shell <name>` starts the chosen shell when it isn't running (after a
  crash: no bar, no wallpaper, Mod + F8 dead), even without `--now`.
- `gnc-update` ends with a big **DONE** in green (or **CHECK** in yellow when
  a step failed) and the time, so it's clear the update has finished.
- Fix: `gnc-speech` said "Speech Note didn't start" while it was running, and
  `gnc-keyboard-check` could miss an installed console keymap: both piped a
  long list into `grep -q`, which with `pipefail` counts as a failure.
- Fix: Mod + c opened Speech Note's window instead of dictating when Speech
  Note wasn't running (and closing that window quit it). The keys now run
  `gnc-speech`, which starts Speech Note in the tray first and waits for it;
  the kit also turns on its "Use system tray" and "Start in tray".
- Fix: Mod + c (dictation) did nothing on machines where Speech Note was newly
  installed ("Action invocation is not enabled in settings"). Setup, the ISO
  and the update now turn on Speech Note's "Allow external applications to
  invoke actions" (Settings → Accessibility), keeping your other settings.

## 2026-12-05
- **`gnc-unpack FILE…`**: unpacks any archive (zip, tar.gz / .xz / .zst, 7z,
  rar, iso, deb, rpm …) into a folder next to it, without a folder inside a
  folder and without overwriting anything; `-l` lists, `-d DIR` picks the
  place; a lone `.gz` / `.xz` / `.zst` file is decompressed beside itself.
- **Ark** (open and make zip, tar, 7z, rar …; Thunar's right-click "Extract
  here" through thunar-archive-plugin) and **VLC** (video, audio, DVDs,
  streams) are in the kit.
- `gnc-shell noctalia --now` gives Noctalia the kit's wallpaper when it has
  none yet (switching from Dux left a black screen).
- Fix: Dux could run while Noctalia was the chosen shell (Dux's own systemd
  service came back with a Dux update): Noctalia's keys (launcher, lock)
  did nothing and two clipboard managers fought. The kit now masks that
  service; niri's `shell.kdl` is the only place a shell starts from, and
  `gnc-shell … --now` stops the service too.
- **The system is now called Fedora GNC** (private use only, so not bound by
  the Fedora Remix naming; public places such as this README keep "One-Handed
  Fedora Remix"). New name in /etc/os-release (fastfetch, boot menu for new
  kernels), the installer, the ISO file (`Fedora-GNC-45-….iso`), the boot
  screen and wordmark ("One-Handed / Fedora GNC"), the wallpaper heading,
  `gnc-version`, `gnc-update`, the Welcome window and the trainer sheets. The
  guides' folder is now `~/Documents/Fedora-GNC-docs` (the update moves the old
  one).
- README: a highlighted notice at the top that the remix and its ISO are for
  private, personal use only and must not be distributed.
- **termide**: editor, two-panel file manager, terminals and git in one
  terminal window. Installed from its latest release .rpm (checksum-verified);
  its Alt + letter panel keys are also on Ctrl + F-keys for one hand, and
  Ctrl + p reaches every action. Keys: docs/termide.md.

## 2026-12-04
- **KeePassXC** (passwords, offline) on **Mod + F7**: opens it or brings it to
  the front. Wallpaper, trainer and docs (keepassxc.md) updated.
- **The guides on every machine**: new installs (ISO and `fedora-setup.sh`) put
  every doc in `~/Documents/OneHanded-Fedora-Remix-docs`, like `gnc-update`
  already did; `gnc-learn docs` (`g` in the menu) opens the folder.
- **OpenConnect VPN**: `openconnect` with NetworkManager's plugin and
  `nm-connection-editor`, for Cisco AnyConnect / Secure Client and other VPNs.
  How to add and connect: docs/vpn.md.
- **rodeo**: a two-panel file manager like Midnight Commander with Vim-style
  keys, a preview and a file finder; the kit sets its keys to e h t d (k k =
  trash, j = tree) and adds mc's F-keys (F12 switches panels). Installed from
  its latest release .rpm (checksum-verified). Keys: docs/rodeo.md.

## 2026-12-03
- **Midnight Commander** (`mc`): two panels like Norton Commander, F-keys;
  F12 switches panels (one hand), F4 edits in nvim. Keys: docs/mc.md.
- **Automatic lock** (`gnc-lock`): the screen locks with your password after 5
  idle minutes, the screens turn off after 10, and it always locks before
  suspend. Times: `ONEHAND_LOCK_MINUTES`, `ONEHAND_SCREEN_OFF_MINUTES`
  (docs/niri.md, "Automatic lock").
- **PDFs: zathura**, a keyboard PDF viewer with the kit's keys (h / t scroll,
  H / T pages, e / d sideways, k two pages), the default for PDFs. Keys:
  docs/zathura.md.
- fish: `cd..` / `cd/path` / `cd~/path` without the space become `cd ..` etc.
  instead of "Unknown command".
- `tools/download-iso.sh` shows a progress bar for each part and resumes a
  broken download (it used to sit on "Downloading SHA256SUMS" while fetching
  the whole ISO silently).

## 2026-12-02
- **PrtSc does nothing** (keyd): on the ThinkPad it sits next to Right Alt and
  got pressed instead of Mod; the G413 has none. Screenshots stay on
  Mod + F9 / F10 / F12; the Print shortcuts in niri are gone.
- **Visual Studio Code** (`code`, from Microsoft's repo) on new installs, the
  ISO and with the update. No one-handed keymap yet; it's an extra next to
  nvim, Fresh, Zed, Helix and Geany.
- Fix: file dialogs (Open / Save as) didn't open in niri. GNOME's portal draws
  them with Nautilus, which the kit doesn't install; they now come from the
  GTK portal (`~/.config/xdg-desktop-portal/niri-portals.conf`).
- **Thunar** (graphical file manager, with picture thumbnails) is in the base
  packages: new installs, the ISO and the update. yazi stays the keyboard one.
- **USB sticks mount by themselves:** udiskie starts with niri and mounts
  them in `/run/media/<you>/` with a notification; `udiskie-umount -a` or its
  tray icon before unplugging (docs: niri.md, "USB sticks and SD cards").
- Fix: the update left out the boot screen's files, so updated machines kept
  the plain-text boot (the ISO was fine). Building the update package now
  fails if update.sh uses a file the package doesn't have.
- Fix: `gnc-bootscreen onehand` also installs Plymouth's two-step engine
  (`plymouth-plugin-two-step`), which some systems lack ("two-step.so does not
  exist"), and Fedora's spinner theme when only its folder exists (fedora-logos
  creates it); it stops with a clear message if the spinner pictures are missing.
- **Codename GNC** in the branding: the logo's key is labelled GNC; the wordmark
  and the boot screen add "codename GNC" under One-Handed; so does the cheat-sheet
  wallpaper's title.
- **Boot screen:** the kit's logo and name on dark blue with Fedora's spinner
  (a Plymouth theme), on new installs, the ISO and with the update.
  `gnc-bootscreen onehand | fedora` switches; updates keep your choice.
- `gnc-bootscreen` (no argument) checks what the boot screen needs and names
  what's missing; `gnc-bootscreen onehand` also adds `rhgb quiet` to the
  kernel line when it isn't there (no picture without it). It also flags the
  plain-text theme, and kit updates set the kit's again when it was chosen but
  isn't in use.
- fastfetch: kit updates clear its logo cache, so a changed logo shows (it kept
  drawing the old one).

## 2026-12-01
- Key trainer: the key to press is much bigger: in the answer line, and on the
  keyboard map it grows and stands out.
- **Fix:** the update stopped right after installing Noctalia on a machine that
  had never switched shells (no `~/.config/niri/shell.kdl` yet).
- **Every tutorial in one place: `gnc-learn`** (launcher: *One-Handed Learning*,
  docs/learn.md). One menu for the key trainer, the niri Dojo, a new **Neovim
  tutor** (Polish, vimtutor-style, for LazyVim with the one-handed keys; your
  copy keeps its progress, `--new` starts over), the weekly cheat sheets and
  the niri tutorial. They're installed for every user in
  `/usr/local/share/onehand/learn` by setup, the ISO and the update, so every
  machine has the same lessons (before, the trainer and cheat sheets only
  reached `~/Documents` through the update). In the repo they moved to
  `files/learn/` (from `docs/learn/` and `files/docs/`). The Welcome window's
  key page opens them too.

## 2026-11-30
- **One kit, one branch:** `main` now has everything `shell-toggle` had: Dux or
  Noctalia per user (`gnc-shell`) and the Noctalia login screen. Machines on
  `shell-toggle` move to `main` by themselves at the next `gnc-update`.
- **Mango removed** (the second session): the update uninstalls `mangowm` and
  `xdg-desktop-portal-wlr` and deletes `~/.config/mango`; Terra now provides
  only the Noctalia login screen. `docs/mango.md` is gone.
- **Fix:** fish 4.8 printed "Path '/usr/share/fish/functions' does not exist" at
  every new terminal (zoxide before 0.9.9 reads fish's `cd.fish` from disk).
- fastfetch with the kit's logo (a real picture in Ghostty, coloured blocks in
  foot and the console) and the kit version: run `fastfetch`.
- Starship: battery level on the laptop when it's at 30 % or less (red at 15 %);
  machines without a battery never show it.
- Starship: `+12 -3` (lines added / removed since the last commit) and
  `sudo` before the arrow while sudo remembers your password.
- Starship prompt starts with you@machine and the folder you're in:
  `andrzej@ultramarine in ~/g/fedora-gnc/update (main) ❯`.
- Screen resolution and scale in `gnc-monitors`: `ONEHAND_MAIN_MODE` / `_SCALE`,
  `ONEHAND_SECOND_MODE` / `_SCALE` in `~/.config/environment.d/onehand.conf` (the
  screens are placed side by side for their scaled size); `gnc-monitors --modes`
  lists the resolutions. `docs/niri.md`, "Resolution and scale".
- `gnc-login`: switch to the kit's login screen (`gnc-login greetd`: Noctalia where
  the kit has it, else the text login; `gnc-login text`) and back to the one you
  had (`gnc-login back`: SDDM on Ultramarine / KDE, GDM on GNOME). Machines
  that came with another login manager kept it until now. `docs/login.md`.
- Starship prompt in bash and zsh too, not only fish: `/etc/profile.d/onehand-starship.sh`,
  and the update adds one line to `~/.zshrc` when zsh is your shell.
- `gnc-update`: one command for everything: the kit (git pull in your clone +
  `update.sh`), then the system (`dnf upgrade --refresh`, `flatpak update`),
  and whether to reboot. `gnc-update kit` / `system` / `--check`. The kit
  version notification now points to it.
- Browsers (Brave, Brave Nightly, Chrome) open on the workspace you're on, next
  to your window, instead of jumping to `web` (niri and Mango). Still two
  thirds wide under niri.

## 2026-11-29 (branch `shell-toggle`)
- **Starship prompt** in fish (COPR `chronoscrat/starship`,
  `files/starship/starship.toml`): folder, git branch and status, the current
  Kubernetes context and namespace, the time on the right; how long a slow
  command took and a failed command's exit code. Plain Unicode, no Nerd Font.
- `gnc-greeter` writes why it chose the text login, plus the Noctalia
  greeter's errors, to `/var/log/noctalia-greeter/gnc-greeter.log`.
- **Commands renamed `onehand-*` -> `gnc-*`** (`gnc-shell`, `gnc-version`,
  `gnc-monitors`, `gnc-snapshots`, `gnc-dojo`, …, and `gnc-greeter`). The
  update points greetd, the Welcome unit, desktop files and your niri / Mango /
  fish configs at the new names, then removes the old commands. Services and
  config files keep their names (`onehand-rules.kdl`, `onehand-ydotoold`, …).
- **Fix:** `update/update.sh` stopped with "cannot stat …/files/login/onehand-greeter":
  the update package didn't include `files/login`. It does now, and a new
  check makes sure the package holds every file `update.sh` installs.
  `onehand-shell` also restores Mango's `shell.conf` if niri rejects a switch.
- **Two desktop shells, switched per user:** Dux Shell and Noctalia are both
  installed; `onehand-shell noctalia` / `onehand-shell dux` picks one (from the
  next login, or `--now`). The shell's autostart and keys moved out of
  `config.kdl` / `config.conf` into `shell-dux.*` and `shell-noctalia.*`; the
  active one is copied to `~/.config/niri/shell.kdl` and
  `~/.config/mango/shell.conf`. Same keys with both. Dux now starts from niri
  (`spawn-at-startup "dms" "run"`) instead of systemd, so the old
  `niri.service.wants/dms.service` link is removed. New users get Dux
  (`DEFAULT_SHELL` in `fedora-setup.sh`).
- **Noctalia login screen** (greetd): right-handed Dvorak, kit wallpaper, niri
  preselected. `onehand-greeter` falls back to the text login (tuigreet) when
  it can't start, e.g. in a VM without 3D; `sudo touch /etc/onehand/text-login`
  keeps the text login. `LOGIN_SCREEN=tuigreet` in `fedora-setup.sh` skips it.
  Terra now allows `mangowm` and `noctalia-greeter`.

## 2026-11-28
- Rune removed; **Geany** added (light GTK IDE, from Fedora). Geany keeps its
  own Ctrl keys, but every shortcut that needed Alt (Right Alt is Mod) moved to
  Ctrl (+ Shift): back / forward Ctrl + [ / ], move line Ctrl + Shift + ↑ / ↓,
  preferences Ctrl + Shift + p; F3 sidebar, F12 message window. Opens on the
  `code` workspace (niri and Mango). The update installs it and removes Rune
  from /opt/rune (`~/.rune` is left). `docs/geany.md`.

## 2026-11-28
- `tools/download-iso.sh` / `.ps1` without a tag fetch the newest ISO built
  from `main`. ISOs from other kit branches (release tags `iso-<branch>-…`,
  e.g. the `noctalia` edition) are only downloaded when you name their tag.

## 2026-11-27
- VM docs are for VMware Workstation now (VirtualBox dropped): 3D acceleration,
  graphics memory, UEFI, and the `mks.enable3d` fix when 3D is greyed out.
- The ISO can be built on GitHub instead of in a VM: the private repository
  `luzikaj/onehand-iso` runs `build-spin.sh` in a privileged Fedora container
  (`tools/ci-build-iso.sh`), by hand or every Monday when the kit changed, and
  keeps the newest three ISOs as releases (in parts under GitHub's 2 GB limit).
  `tools/download-iso.sh` (Windows: `tools/download-iso.ps1`) downloads, joins
  and checks one. Private because the
  ISO isn't ours to share; this kit stays public.
- `build-spin.sh` labels the whole image for SELinux when the build host has
  SELinux off (a container), and the CI build refuses an ISO without labels.

## 2026-11-26
- `docs/commands.md`: every `onehand-*` command and `install-*` helper in one
  place, with what it does, its key, whether it needs sudo, whether it runs by
  itself, and its full help text. Generated by `tools/list-commands.py` from
  the scripts' own headers; CI checks it's current.

## 2026-11-25
- The update no longer stops when a repository can't be reached (it hit
  Terra's mirror service, `tetsudou.fyralabs.com`, being down on Ultramarine):
  every dnf call in `update.sh`, `install-lfk` and the Welcome window's update
  skips unreachable repositories, as `fedora-setup.sh` already did; Mango
  says so if it couldn't be installed.
- Mango (MangoWM) as a second session next to niri: login screen F3 -> Mango
  (tuigreet now lists every session and remembers the last). Scroller layout
  like niri, plus tile / monocle / dwindle on Mod + /; the same one-handed keys
  and Dux Shell; tags 1-4 = code, web, notes, vm with the same app rules.
  `mangowm` from Terra, limited to that package (`includepkgs=mangowm`);
  `xdg-desktop-portal-wlr` + `slurp` for screen sharing. `docs/mango.md`.
- `docs/packages.md`: every package the kit adds (Fedora, other repositories,
  downloaded releases, Flatpaks), the repositories it enables, what it removes
  and the ISO's own base, with what each is for. Generated by
  `tools/list-packages.py` from `fedora-setup.sh` and `niri-spin-base.ks`; CI
  fails if it's out of date. Group headings added to `DNF_PACKAGES`.

## 2026-11-24
- Kit versions: `onehand-version` shows the installed kit version
  (commit date + hash, e.g. `2026.11.24+719d097`) and whether a newer one
  exists (via your clone of the repo, or `gh`), with what's new. The ISO,
  fedora-setup.sh and the update package write `/etc/onehand/version`; the
  update shows "old -> new"; `VERSION` in the repo is filled in by
  `git archive`. Once a day after login a notification says when a newer kit
  exists. The Welcome window shows the version (and the check on its Updates page).
- Mod + F8: Dux's power menu (`dms ipc call powermenu toggle`): L lock, S
  suspend, X log out, R reboot, P power off (hold to confirm).
- niri Dojo in the kit: `onehand-dojo` (two screens; hands over to the
  one-screen course when there's only one) and `onehand-dojo-solo` (laptop),
  from the scripts made on 2026-11-17. Launcher entry *niri Dojo*; Welcome →
  The one-handed keys → `d`. Lesson 1 (two screens) follows today's Mod + End
  (you stay on the main screen); practice windows open in foot first (VMs).
  `docs/dojo.md`.

## 2026-11-22
- Vimium C removed: no browser policy, no import file, no Welcome step, no
  docs page. The update and fedora-setup delete the old policy files
  (`/etc/brave/…` and `/etc/opt/chrome/…/onehand-vimium-c.json`); a copy the
  browsers already installed is removed by hand. The wallpaper's Browser card
  is now a yazi (Files) card; trainer week 3 is "Files and terminal".

## 2026-11-20
- `update/update.sh` runs from a Git copy of the repo too: it builds the update
  package from the repo first, then runs that (before, it stopped with
  "files/ is missing").

## 2026-11-17
- Fresh installs: the installer wrote its own keyboard choice (Polish QWERTY)
  to the new system, so the greetd / tuigreet login was not Dvorak.
  `onehand-keyboard-firstboot.service` (`onehand-keyboard-check --firstboot`)
  now puts right-handed Dvorak back on the console and login screen on the
  first boot, before the login screen starts, and rebuilds the boot image for
  an encrypted disk.

## 2026-11-16
- Screenshots on the F-keys: Mod + F9 window, Mod + F10 selection, Mod + F12
  whole screen (Print keys still work). Audio devices moved to Mod + F11.
- Rune (rune.build) in /opt/rune from its latest GitHub release, checked
  against GitHub's SHA-256 for the file (setup, ISO build, update package).
  `~/.rune/config.yaml`: exo mode with your Helix (`hx`) as the editor, so the
  editing keys are yours; Rune's commands behind a leader (Menu or Scroll Lock,
  via `gui.key_mapping`) + niri's letters (e h t d windows, Enter terminal,
  Backspace close, ' prompt, f / / search, g / r / s code). niri rule: `code`.
  `docs/rune.md`.
- Helix back (Fedora's `helix` package, command `hx`) with the one-handed
  config from before the kit was in Git: e h t d move, k delete, D delete
  without copying, j till, l / L word end, Ctrl+t leaves insert, z h / t / H / T
  / u view, Space w + e h t d splits. Same keys as Zed's Helix mode. `docs/helix.md`.
- yazi (file manager) from the `lihaohong/yazi` COPR, with preview helpers
  (poppler-utils, ffmpegthumbnailer, 7zip, ImageMagick). Keys prepended in
  `~/.config/yazi/keymap.toml`: e h t d move, H / T preview, E / D history,
  k trash / K delete, j new tab / J rename tab; h / t in every list and
  LazyVim-style moves in text boxes. fish: `y` opens it and keeps its folder.
  Docs: `docs/yazi.md`.

## 2026-11-13 (evening)
- Login screen in Dvorak on existing systems: the update package now runs
  `onehand-keyboard-check --fix` when the check fails (before, it only
  reported it). The check and the fix know SDDM, which on Wayland ignores the
  X11 setting and reads `~sddm/.config/kxkbrc` instead; fedora-setup writes it too.
- lfk (Kubernetes TUI) from its latest GitHub release RPM, checksum-verified
  against `checksums.txt`. Keys set to the one-handed scheme: e h t d move,
  H / T scroll the preview; diff k, new tab j, Secret editor l, theme / tree J,
  rare types K. Docs: `docs/lfk.md`.
- `github_rpm` takes any checksum file name (k9s: checksums.sha256, lfk: checksums.txt).

## 2026-11-13
- Break reminders (`onehand-breaks`): a 20-second micro break every 25 minutes
  of use, every third one a 5-minute break with a countdown window; time away
  from the keyboard counts. Mod + , pauses them for an hour.
- Window finder (`onehand-windows`, Mod + .): every open window, last used first;
  type to filter, Enter to jump. Mod + . then Enter flips between the last two.
- Snapshots (`onehand-snapshots`): snapper takes a Btrfs snapshot before and
  after every dnf transaction (dnf5 actions plugin) and of /home every hour;
  VM images get their own subvolume. Set up on first boot. New packages:
  swayidle, snapper, libdnf5-plugin-actions.
- One main screen: all workspaces on the main screen. The second screen shows the
  cheat-sheet wallpaper; Mod + End sends the focused window there (focus stays on
  the main screen) or brings it back; Mod + q puts it to sleep / wakes it.
  `ONEHAND_SECOND_SCREEN=on-demand` keeps it asleep unless a window is sent;
  `ONEHAND_LAYOUT=split` keeps the old two-screen layout.

## 2026-11-12
- Mod + j: switch focus between floating and tiled windows (a floating window
  could hide a tiled one with no key to reach it).
- Welcome window tiles itself while the installer runs, so the installer's
  window is alone in front (it opened behind the Welcome window).

## 2026-11-11
- Learning aids: weekly cheat sheets with daily drills (`docs/learn/cheat-sheets.pdf`)
  and an interactive key trainer (`docs/learn/trainer.html`), both built from
  `tools/learn/drills.json`.
- Renamed to **One-Handed Fedora Remix** for the public repository; new logo
  wordmark and wallpaper heading. Licenses: MIT (code, configs), CC BY-SA 4.0
  (docs, artwork), Apache-2.0 (LazyVim starter files).
- `mount-internal-drives.sh` removed (it held one PC's drive IDs).
- Virtual machines: virt-manager on KVM with 3D guests, no password prompts for
  administrators, workspace `vm` on the main screen; `docs/virtualization.md`;
  BUILDING.md tests the ISO in virt-manager.
- README: why niri.
- Kit kept in Git: update package and wallpaper are built from the repository
  (`tools/make-update-package.sh`, `tools/wallpaper/build.sh`).

## 2026-11-10
- One-Handed Fedora Remix name and logo; Welcome window (live installer + first-login checklist).
- Two monitors (ASUS main, BenQ right) with named workspaces and window rules.
- Dictation with Speech Note; Vimium C with one-handed keys (`f` = bookmarks).
- Ghostty with fish, copy/paste without Shift; foot as fallback (`onehand-terminal`).
- Sticky Right Ctrl/Shift (keyd), forgotten after 1 s.
- `onehand-keyboard-check`: right-handed Dvorak everywhere (console, login, disk unlock).
- Development: Python 3 (pipx, uv), .NET 10 SDK, JetBrains Toolbox. Helium removed.
- ISO build: small kickstart (files copied in, not embedded), dependency check
  in `--generate-only`, i3 release identity so the installer avoids Firefox.
- Per-tool shortcut guides in `docs/`.
