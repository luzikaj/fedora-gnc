# Commands

Every command One-Handed Fedora Remix adds. The `gnc-*` commands are in
`/usr/local/bin`, so they work in any terminal; the `install-*` helpers stay in
the kit's folder. Each section below is the command's own help text (the
comment at the top of the script). **Generated** by `tools/list-commands.py`;
CI checks this page is current.

| Command | What it does | Key | Needs sudo | Runs by itself |
|---|---|---|---|---|
| [`gnc-bootscreen`](#gnc-bootscreen) | the boot screen: the kit's logo on dark blue, or Fedora's |  | asks for sudo itself |  |
| [`gnc-breaks`](#gnc-breaks) | break reminders for the working hand; pause, status, a break now | Mod + , (`pause`) | no | `daemon` at every niri login |
| [`gnc-dictate`](#gnc-dictate) | dictation with Voxtype (Whisper, offline) into the focused window | Mod + c, Mod + i (`stop`) | no |  |
| [`gnc-dojo`](#gnc-dojo) | hands-on niri lessons, checked live (two screens; one-screen course by itself) |  | no |  |
| [`gnc-dojo-solo`](#gnc-dojo-solo) | the one-screen (laptop) niri lessons |  | no |  |
| [`gnc-drives`](#gnc-drives) | mount your internal data drives at every boot, without a |  | no |  |
| [`gnc-keyboard-check`](#gnc-keyboard-check) | is right-handed Dvorak set everywhere? `--fix` repairs it |  | `--fix` asks for sudo; `--firstboot` runs as root (service) | `--firstboot` once after installing (onehand-keyboard-firstboot.service) |
| [`gnc-learn`](#gnc-learn) | every one-handed tutorial in one menu (launcher: One-Handed Learning) |  | no |  |
| [`gnc-lock`](#gnc-lock) | the screen locks by itself when you're away (password to unlock) |  | no |  |
| [`gnc-login`](#gnc-login) | the login screen: the kit's (greetd: Noctalia or text) or back to SDDM / GDM |  | asks for sudo itself; run it as you |  |
| [`gnc-monitors`](#gnc-monitors) | screen layout for niri (main / second screen, workspaces) |  | no | `--login` at every niri login |
| [`gnc-nvidia`](#gnc-nvidia) | NVIDIA's driver for this card, GPU video decoding, full codecs, niri's VRAM fix |  | `install`, `codecs`, `undo` ask for sudo themselves; run it as you |  |
| [`gnc-obsidian`](#gnc-obsidian) | Obsidian plugins into your vaults: the Excalidraw plugin |  | no, run it as you (plugins go into your vaults) |  |
| [`gnc-resolve`](#gnc-resolve) | DaVinci Resolve from Blackmagic's download, with the libraries and fixes Fedora needs |  | `install`, `fix`, `undo` ask for sudo themselves; run it as you |  |
| [`gnc-rust`](#gnc-rust) | Rust on demand: rustup, rust-analyzer in every editor, bacon beside the editor, mold |  | `install` asks for sudo itself (dnf); run it as you |  |
| [`gnc-search`](#gnc-search) | find any file on your disks by typing part of its name (fzf) |  | no |  |
| [`gnc-second-screen`](#gnc-second-screen) | send a window to the second screen and back; sleep / wake it | Mod + End (`send`), Mod + q (`toggle`) | no |  |
| [`gnc-shell`](#gnc-shell) | switch the desktop shell between Dux and Noctalia |  | no |  |
| [`gnc-snapshots`](#gnc-snapshots) | Btrfs snapshots: list, undo an update, get back a file |  | `setup`, `undo` (sudo); `list` / `files` work as you (wheel group) | `setup` once (onehand-snapshots-setup.service); `dnf-pre` / `dnf-post` by dnf |
| [`gnc-speech`](#gnc-speech) | send an action to Speech Note (what Mod + c / i / a / x run) | Mod + a (`start-reading-clipboard`), Mod + x (`cancel`) | no |  |
| [`gnc-steam`](#gnc-steam) | Steam on demand, with the 32-bit libraries and NVIDIA driver it needs |  | `install` asks for sudo itself (dnf); run it as you |  |
| [`gnc-storage`](#gnc-storage) | how full your disks are, in one table (size, used, free, a bar) |  | no |  |
| [`gnc-terminal`](#gnc-terminal) | Ghostty, or foot when Ghostty can't start (VMs) | Mod + Enter | no |  |
| [`gnc-unpack`](#gnc-unpack) | unpack any archive into a folder next to it, one command for all |  | no |  |
| [`gnc-update`](#gnc-update) | update everything: the kit, then the system (dnf, Flatpaks); says when to reboot |  | asks for sudo itself; run it as you |  |
| [`gnc-version`](#gnc-version) | installed kit version; is a newer one available? |  | no | `--notify` once a day after login |
| [`gnc-welcome`](#gnc-welcome) | the Welcome window: install, first steps, keys, updates |  | no | on the live USB and at the first login |
| [`gnc-windows`](#gnc-windows) | find any open window by typing, jump to it | Mod + . | no |  |
| [`install-jetbrains-toolbox`](#install-jetbrains-toolbox) | install / update JetBrains Toolbox (checksum-verified) |  | yes (run with sudo) |  |
| [`install-lfk`](#install-lfk) | install / update lfk (checksum-verified) |  | yes (run with sudo) |  |
| [`install-lorien`](#install-lorien) | install / update Lorien, the infinite-canvas drawing app (sha256-pinned) |  | yes (run with sudo) |  |
| [`install-luciole`](#install-luciole) | install or upgrade Luciole, Noctalia's file manager (and |  | no |  |
| [`install-passenger`](#install-passenger) | install Passenger, the C# / .NET IDE, for you (checksum-verified) |  | no, run it as you (asks for sudo only for missing libraries) |  |
| [`install-rodeo`](#install-rodeo) | install or upgrade rodeo (two-panel file manager, Midnight |  | no |  |
| [`install-termide`](#install-termide) | install or upgrade termide (terminal workspace: editor, |  | no |  |
| [`install-plugins.sh`](#install-plugins.sh) | yazi's plugins for the kit, or their updates |  | no |  |

## gnc-bootscreen

Installed as `/usr/local/bin/gnc-bootscreen`. More in [login.md](login.md#boot-screen).

```
gnc-bootscreen: the picture while the computer starts and shuts down (Plymouth).

  gnc-bootscreen            which boot screen is in use, and a check of
                            everything it needs (asks for sudo to look
                            inside the boot image)
  gnc-bootscreen onehand    the kit's: its logo and name on dark blue, Fedora's
                            spinner below (the disk password box, if you use
                            one, appears in the middle)
  gnc-bootscreen fedora     back to Fedora's (the computer maker's logo + spinner)

Your choice is kept in /etc/onehand/bootscreen; kit updates respect it.
Switching rebuilds the boot image (initramfs): about a minute. The new screen
shows from the next boot. It only appears with "rhgb quiet" on the kernel
line (Fedora's default); `gnc-bootscreen onehand` adds them when missing.
Preview it without rebooting: sudo plymouthd; sudo plymouth --show-splash;
sleep 5; sudo plymouth quit
```

## gnc-breaks

Installed as `/usr/local/bin/gnc-breaks`. More in [niri.md](niri.md#break-reminders).

Key: Mod + , (`pause`).

```
gnc-breaks: break reminders. One hand does all the work, so give it rests.

Every 25 minutes of use: a 20-second micro break (a notification with one
short exercise). Every third break: a 5-minute break in a small window with a
countdown. Stepping away counts: 2 idle minutes reset the timer, and 5 idle
minutes (or a locked screen) count as the long break.

  gnc-breaks daemon    run in the background (started at niri login)
  gnc-breaks pause     (Mod + ,) pause reminders for an hour; again: resume
  gnc-breaks now       take a long break now
  gnc-breaks status    time to the next break

Settings (in ~/.config/environment.d/onehand.conf, then log in again):
  ONEHAND_BREAKS=off              no reminders at all
  ONEHAND_BREAK_EVERY=25          minutes of use between breaks
  ONEHAND_BREAK_SECONDS=20        length of a micro break
  ONEHAND_LONG_BREAK_EVERY=3      every Nth break is a long one (0 = never)
  ONEHAND_LONG_BREAK_MINUTES=5    length of a long break
  ONEHAND_BREAK_PAUSE_MINUTES=60  how long Mod + , pauses them
```

## gnc-dictate

Installed as `/usr/local/bin/gnc-dictate`.

Key: Mod + c, Mod + i (`stop`).

```
gnc-dictate: dictation with Voxtype (Whisper, offline) into the focused window.

  gnc-dictate              start dictating, or stop and type the text (Mod + c)
  gnc-dictate stop         stop and type the text (Mod + i)
  gnc-dictate status       Voxtype, its service, model and settings
  gnc-dictate install      install Voxtype, the model and the service (asks first)
  gnc-dictate undo         remove Voxtype; Mod + c goes back to Speech Note

Voxtype types with wtype, so Polish letters come out right whatever the
keyboard layout. Settings: ~/.config/voxtype/config.toml (the kit writes
Polish + English and the multilingual "small" model; for better accuracy on
a strong machine: model = "medium", then gnc-dictate install again).
Without Voxtype, Mod + c / i still use Speech Note (gnc-speech).
```

## gnc-dojo

Installed as `/usr/local/bin/gnc-dojo`. More in [dojo.md](dojo.md).

```
gnc-dojo: hands-on niri practice with YOUR one-handed shortcuts
(One-Handed Fedora Remix; launcher: "niri Dojo")

Run it in a terminal inside niri:   gnc-dojo
With one screen it runs the one-screen course (gnc-dojo-solo) instead.

It opens practice windows A, B and C, gives you one task at a time, and
watches niri (through `niri msg`) to see when you've done it, then moves on.
You never type anything into this terminal: just use the shortcuts.

Keys are the letters on your right-handed Dvorak keycaps.
Mod = hold Right Alt (or the left Win key).

  gnc-dojo            full course (about 5 minutes)
  gnc-dojo --from 4   start at lesson 4
  gnc-dojo --solo     the one-screen course, even with two screens
  Ctrl+C in this window   stop at any time (practice windows are closed)

Needs: niri, jq, and a terminal (ghostty, foot, alacritty or konsole).
```

## gnc-dojo-solo

Installed as `/usr/local/bin/gnc-dojo-solo`. More in [dojo.md](dojo.md).

```
gnc-dojo-solo: hands-on niri practice on ONE screen (laptop or desktop)
(One-Handed Fedora Remix; `gnc-dojo` starts it by itself on one screen)

Run it in a terminal inside niri:   gnc-dojo-solo   (or gnc-dojo --solo)

Same idea as gnc-dojo, for a single screen: this guide window floats in
a corner of your practice workspace, and every task also pops up as a
notification, so you can still read it on another workspace.
You never type into this terminal: just use the shortcuts.

Keys are the letters on your right-handed Dvorak keycaps.
Mod = hold Right Alt (or the left Win key). No Shift, no arrows, no
navigation keys needed, so it works the same on a laptop keyboard.

  gnc-dojo-solo            full course (about 5 minutes)
  gnc-dojo-solo --from 4   start at lesson 4
  Ctrl+C in this window             stop (practice windows are closed)

Needs: niri, jq, a terminal (ghostty, foot, alacritty or konsole).
Optional: notify-send (libnotify) for the pop-up copy of each task.
```

## gnc-drives

Installed as `/usr/local/bin/gnc-drives`.

```
gnc-drives: mount your internal data drives at every boot, without a
password (USB sticks are udiskie's job; the Windows disk is left alone).

  gnc-drives            what's there and what would happen to each partition
  gnc-drives auto       add every data partition to /etc/fstab (asks first):
                        each gets a planet of its own under /drives
                        (/drives/mars, /drives/jupiter, …;
                        the same drive always the same planet) and a place
                        in the file managers' sidebar; skipped at boot if missing
  gnc-drives undo       remove what gnc-drives added (the drives stay as they are)

ONEHAND_DRIVES_NAMES=labels gnc-drives auto: /drives/<label> instead of planets.

Never touched: the disk the system runs from, any disk with Windows on it
(Windows' own system partitions, its "System Reserved" boot partition on
older disks, or BitLocker), USB and removable drives,
EFI and swap partitions, and anything already in /etc/fstab.
/etc/fstab is backed up first (/etc/fstab.bak.<time>) and checked before use.
```

## gnc-keyboard-check

Installed as `/usr/local/bin/gnc-keyboard-check`. More in [keyboard.md](keyboard.md).

```
gnc-keyboard-check: is right-handed Dvorak in force everywhere?

  gnc-keyboard-check         check every place the layout is set
  gnc-keyboard-check --fix   set it again where it's wrong (asks for sudo)
  gnc-keyboard-check --firstboot   (root, once after installing; see the service)

Layers checked:
  desktop (niri, and every app in it)  layout dvorak_r_pl from /etc/xkb
  text console + login screen          /etc/vconsole.conf
  disk-unlock prompt at boot           the console keymap inside the initramfs
  X11 setting (GDM, LightDM, …)        localectl X11 layout
  login screen                         the login manager in use (SDDM keeps
                                       its own file; the others follow X11)
  key remapping                        keyd (Right Alt, sticky Ctrl/Shift)
```

## gnc-learn

Installed as `/usr/local/bin/gnc-learn`. More in [learn.md](learn.md).

```
gnc-learn: every one-handed tutorial in one menu (launcher: One-Handed Learning).

The same lessons on every machine with the kit: they're installed in
/usr/local/share/onehand/learn for every user.

  gnc-learn                the menu (one key per tutorial)
  gnc-learn trainer        key trainer in the browser (4 weeks of drills)
  gnc-learn dojo [ARGS]    niri Dojo, live-checked niri lessons (--solo, --from N)
  gnc-learn nvim           Neovim tutor (Polish): your own copy, progress kept
  gnc-learn nvim --new     Neovim tutor from the start again
  gnc-learn helix          Helix tutor: your own copy, progress kept
  gnc-learn helix --new    Helix tutor from the start again
  gnc-learn sheets         printable weekly cheat sheets (PDF)
  gnc-learn niri           the niri tutorial (PDF)
  gnc-learn rust           Learning Rust: 12 lessons in the kit's toolchain
                           (needs gnc-rust install first; it says so)
  gnc-learn docs           the kit's guides (keys of every app): opens the
                           folder ~/Documents/Fedora-GNC-docs
  gnc-learn where          where the files are
```

## gnc-lock

Installed as `/usr/local/bin/gnc-lock`.

```
gnc-lock: the screen locks by itself when you're away (password to unlock).

  gnc-lock            lock now (the active shell's lock screen: Dux or
                      Noctalia; same as Mod + Delete)
  gnc-lock daemon     watch for idle time (niri starts it at login): lock
                      after ONEHAND_LOCK_MINUTES (default 5), turn the
                      screens off after ONEHAND_SCREEN_OFF_MINUTES (default
                      10), and lock before suspend / lid close
  gnc-lock status     is the watcher running, and with which times

Change the times in ~/.config/environment.d/onehand.conf, e.g.
  ONEHAND_LOCK_MINUTES=10
then log out and back in. 0 turns the automatic lock off.
A video playing in the browser or a player keeps the screen on.
```

## gnc-login

Installed as `/usr/local/bin/gnc-login`. More in [login.md](login.md).

```
gnc-login: choose the login screen: the kit's (greetd) or the one you had.

  gnc-login             which login screen is in use
  gnc-login greetd      the kit's login screen: the Noctalia screen (the text
                        login when it isn't installed or can't start); niri
                        preselected
  gnc-login text        the kit's text login (tuigreet) only
  gnc-login back        back to the login screen you had before (SDDM on
                        Ultramarine / KDE, GDM on GNOME, …)
  gnc-login screen      the Noctalia login screen only on your main screen
                        (ONEHAND_MAIN_MONITOR, ASUS; run it in niri). With
                        two screens it otherwise shows on both, and only
                        one takes the keyboard
  gnc-login screen all  on every screen again

Your choice is remembered (/etc/onehand/login-choice): when a system
upgrade (e.g. Ultramarine 44 -> 45) switches to its own login screen
(SDDM, Plasma Login), gnc-update puts yours back.

The change shows from the next boot (switching now would end your session).
Nothing is uninstalled, so `gnc-login back` always works. If the new login
screen doesn't come up: Ctrl + Alt + F3, log in, gnc-login back, sudo reboot.
```

## gnc-monitors

Installed as `/usr/local/bin/gnc-monitors`. More in [niri.md](niri.md).

```
gnc-monitors: sets up the screens for niri and pins the named workspaces.

Layout "primary" (the default): you work on the main screen.
  main screen  (in front) -> all workspaces: code, web, notes, vm
  second screen (beside)  -> nothing pinned: it shows the wallpaper (the
                             cheat sheet) until you send a window there
                             (Mod + End). Mod + q puts it to sleep / wakes it.
                             With ONEHAND_SECOND_SCREEN=on-demand it sleeps
                             from login and whenever it's empty.
Layout "split": both screens in use all the time.
  main screen -> code, vm      second screen -> web, notes

Runs at every niri login (spawn-at-startup "gnc-monitors" "--login");
run it by hand after plugging in a screen. It writes
~/.config/niri/onehand-monitors.kdl, which niri reloads by itself, and
remembers which screen is which for gnc-second-screen.

Your settings from ~/.config/environment.d/*.conf, read here too: that folder
reaches the session only at login, and gnc-update or a terminal opened
earlier would otherwise run without a line you added since. A value already
in the environment wins (so ONEHAND_SECOND_ROTATE=90 gnc-monitors tries one).
```

## gnc-nvidia

Installed as `/usr/local/bin/gnc-nvidia`. More in [niri.md](niri.md#nvidia-cards-and-video-codecs).

```
gnc-nvidia: NVIDIA's own driver and full video codecs (RPM Fusion), set up for niri.

  gnc-nvidia            what's here: the card, which driver it needs, what's
                        installed and loaded, Secure Boot, codecs (changes nothing)
  gnc-nvidia install    the driver for this card (asks first), video decoding
                        on the GPU, full codecs, niri's VRAM fix; then reboot
  gnc-nvidia codecs     only the codecs (full ffmpeg, @multimedia); any GPU
  gnc-nvidia undo       remove NVIDIA's driver (back to nouveau); codecs stay

The driver branch comes from the card: RTX 20 / GTX 16 and newer get the
current one (akmod-nvidia); GTX 9xx / 10xx and Volta the last one for them
(akmod-nvidia-580xx); older cards stay on nouveau. Force it with
`install --current` or `install --580xx`.
Secure Boot on: the akmods signing key is enrolled too (a password now, then
"Enroll MOK" on the blue screen at the next boot). Every dnf run takes a
snapshot first, so `gnc-snapshots undo` also takes it back.
```

## gnc-obsidian

Installed as `/usr/local/bin/gnc-obsidian`. More in [excalidraw.md](excalidraw.md#in-obsidian).

```
gnc-obsidian: Obsidian plugins the kit knows, put into your vaults.

  gnc-obsidian                      your vaults and which kit plugins they have
  gnc-obsidian excalidraw [VAULT…]  the Excalidraw plugin (draw .excalidraw
                                    files inside notes) into those vaults, or
                                    into every vault Obsidian knows

A plugin lives inside each vault (.obsidian/plugins/). This downloads its
latest release from GitHub, the same files Obsidian's own plugin browser
gets, and turns it on. Afterwards Obsidian updates it (Settings → Community
plugins → Check for updates). Run it as you, with Obsidian closed.
```

## gnc-resolve

Installed as `/usr/local/bin/gnc-resolve`. More in [resolve.md](resolve.md).

```
gnc-resolve: DaVinci Resolve (free or Studio), installed so it runs on this kit.

  gnc-resolve                 what's here: graphics card, Resolve, the fixes,
                              missing libraries (changes nothing)
  gnc-resolve install [FILE]  install or update Resolve (asks first). FILE is
                              Blackmagic's DaVinci_Resolve_…_Linux.zip or .run;
                              without it, the newest one in Downloads or here
  gnc-resolve fix             only the libraries, fixes and launcher entry, for
                              a Resolve that is already in /opt/resolve
  gnc-resolve run [PROJECT]   start it (what the launcher entry runs)
  gnc-resolve undo            uninstall Resolve; your projects stay

Download Resolve yourself first (Blackmagic asks you to fill in a form):
https://www.blackmagicdesign.com/products/davinciresolve
An NVIDIA card needs NVIDIA's driver: gnc-nvidia install, reboot, then this.
The fixes: Fedora's GLib instead of Resolve's older copy, Python 3.11 beside
Fedora's, X11 + GLX for the window (through xwayland-satellite in niri).
Doesn't start? GNC_RESOLVE_PY311=1 gnc-resolve run makes it use Python 3.11.
```

## gnc-rust

Installed as `/usr/local/bin/gnc-rust`. More in [rust.md](rust.md).

```
gnc-rust: a Rust setup for the kit: rustup, rust-analyzer in every editor, bacon.

  gnc-rust            what's here: toolchain, tools, editor and cargo settings
                      (changes nothing)
  gnc-rust install    everything below (asks first); run it again any time,
                      it only adds what's missing and never overwrites your files
  gnc-rust here [DIR] bacon in a new terminal column next to the editor:
                      checks DIR (default: this folder) on every save
  gnc-rust update     newer Rust (rustup update) and newer bacon / nextest

install puts in: rustup with the stable toolchain (rust-analyzer, clippy,
rustfmt, rust-src); mold (faster linking) and lldb (debugger, lldb-dap) and
just from Fedora; bacon and cargo-nextest (cargo install). Settings: clippy
as the check in Helix, LazyVim's Rust extra, bacon's keys for the right hand
(h / t scroll, F6 check, F7 clippy, F8 tests, F9 run, F5 again, ? help),
mold in ~/.cargo/config.toml, ~/.cargo/bin on the PATH (fish, bash, and apps
started from the launcher after the next login). Fresh and Zed find
rust-analyzer by themselves. Every dnf run takes a snapshot first.
```

## gnc-search

Installed as `/usr/local/bin/gnc-search`. More in [ghostty-fish.md](ghostty-fish.md#finding-files-on-every-disk).

```
gnc-search: find any file on your disks by typing part of its name (fzf).

  gnc-search [WORDS]        files and folders: your home, every /drives/… disk,
                            USB sticks and /mnt; type to narrow the list
  gnc-search -t TEXT        inside files: every line containing TEXT
  gnc-search -a [WORDS]     the whole system too (/usr, /etc, /opt …)
  gnc-search -H …           hidden files and folders too (.config …)
  gnc-search -d DIR …       only in DIR

In the list:  arrows / PgUp PgDn move, Enter opens (in its app; text in
your editor, at the line with -t), F2 shows it in the file manager,
F3 copies its path, F4 prints the path and quits (for cd "$(…)"),
F5 opens it in the editor, F8 preview on / off, Esc quits.
Skipped: .git, node_modules, caches and the Trash.
```

## gnc-second-screen

Installed as `/usr/local/bin/gnc-second-screen`. More in [niri.md](niri.md).

Key: Mod + End (`send`), Mod + q (`toggle`).

```
gnc-second-screen: send windows to the second screen; wake / sleep it.

  gnc-second-screen send     (Mod + End) send the focused window to the
                                 other screen. From the main screen: wakes
                                 the second screen, moves the window there
                                 and keeps you working on the main screen.
                                 From the second screen: brings the window
                                 back (with ONEHAND_SECOND_SCREEN=on-demand,
                                 the second screen then sleeps once empty).
  gnc-second-screen toggle   (Mod + q) wake the second screen, or put it
                                 to sleep (its windows move to the main one)
  gnc-second-screen on | off | status

Which screen is which comes from gnc-monitors (run at every login).
```

## gnc-shell

Installed as `/usr/local/bin/gnc-shell`.

```
gnc-shell: switch the desktop shell between Dux and Noctalia.

The shell gives you the bar, launcher, notifications, clipboard, lock screen,
power menu and wallpaper. Your keys stay the same with either one
(Mod + ' launcher, [ notifications, ] clipboard, Delete lock, F8 power menu,
PgDn settings). The switch is per user: it copies
~/.config/niri/shell-<name>.kdl to shell.kdl.

  gnc-shell              show which shell is active
  gnc-shell noctalia     use Noctalia from the next login
  gnc-shell dux          use Dux Shell from the next login
  gnc-shell dux --now    switch right away, without logging out
```

## gnc-snapshots

Installed as `/usr/local/bin/gnc-snapshots`. More in [snapshots.md](snapshots.md).

```
gnc-snapshots: Btrfs snapshots, so a bad update or a deleted file can be undone.

  - Every dnf install / update / remove takes a "pre" and a "post" snapshot of
    the system (snapper, through dnf5's actions plugin). The last 10 are kept.
  - Your home folder gets an hourly snapshot: the last 6 hours, 7 days and
    2 weeks are kept.
  - VM disk images (/var/lib/libvirt/images) are left out, so big VM disks
    don't fill the drive.

  gnc-snapshots list              what's there (system and home)
  gnc-snapshots changes N         files a dnf transaction changed (N = its pre number)
  gnc-snapshots undo N            put the system's files back as they were before
                                      transaction N (asks first; then reboot)
  gnc-snapshots files PATH [K]    older copies of a file or folder in your home
                                      (K: copy the one from home snapshot K next to it)
  gnc-snapshots setup             (root) set it all up; runs once by itself
  gnc-snapshots dnf-pre PID | dnf-post N    (used by dnf; not for you)

First try `sudo dnf history undo last` for a bad update; `undo` here is the
bigger hammer for when the system is in a mess.
```

## gnc-speech

Installed as `/usr/local/bin/gnc-speech`.

Key: Mod + a (`start-reading-clipboard`), Mod + x (`cancel`).

```
gnc-speech: send an action to Speech Note (what Mod + c / i / a / x run).

  gnc-speech start-listening-active-window   dictate into the current window (Mod + c)
  gnc-speech stop-listening                  stop dictating; the text is typed in (Mod + i)
  gnc-speech start-reading-clipboard         read the clipboard aloud (Mod + a)
  gnc-speech cancel                          stop reading / cancel (Mod + x)

Any other Speech Note action works too (flatpak run net.mkiol.SpeechNote
--help lists them). When Speech Note isn't running, it's started in the tray
first, so the action reaches it instead of opening its window.
```

## gnc-steam

Installed as `/usr/local/bin/gnc-steam`. More in [niri.md](niri.md#steam).

```
gnc-steam: Steam (RPM Fusion) with what it needs to run, for any graphics card.

  gnc-steam            what's here: Steam, the 32-bit graphics libraries, the
                       NVIDIA driver, X11 apps under niri (changes nothing)
  gnc-steam install    everything that's missing (asks first); run it again any
                       time, it only adds what isn't there

install puts in: RPM Fusion if it's off, Steam (brings the 32-bit libraries),
the 32-bit half of NVIDIA's driver, and xwayland-satellite (Steam is an X11
app; niri needs it). An NVIDIA card without NVIDIA's driver: it starts
`gnc-nvidia install` first. No extras (gamescope, MangoHud, GameMode).
Remove it with `sudo dnf remove steam`; your games stay in ~/.local/share/Steam.
```

## gnc-storage

Installed as `/usr/local/bin/gnc-storage`. More in [niri.md](niri.md#how-full-the-disks-are).

```
gnc-storage: how full your disks are, in one table (size, used, free, a bar).
The bar is green, yellow from 75 %, red from 90 %.

  gnc-storage          every disk and USB stick in use
  gnc-storage -a       also the small system ones (boot, EFI)

What takes the space: gdu <folder> (arrows or e h t d, d deletes; ? help).
Another view of the same: duf.
One line per partition, even when it's mounted in several places (the
system's / and /home share one btrfs partition: shown once, with both).
```

## gnc-terminal

Installed as `/usr/local/bin/gnc-terminal`.

Key: Mod + Enter.

```
gnc-terminal: open Ghostty, or foot if Ghostty can't start.

Ghostty needs working 3D graphics; in virtual machines without them it closes
straight away. Then foot (drawn without the GPU) opens instead, and is used
directly for the rest of this login.
  gnc-terminal [ARGS…]   extra arguments go to the terminal
```

## gnc-unpack

Installed as `/usr/local/bin/gnc-unpack`.

```
gnc-unpack: unpack any archive into a folder next to it, one command for all
kinds (zip, tar.gz / .xz / .bz2 / .zst, 7z, rar, iso, deb, rpm, cab, …).

  gnc-unpack FILE…          each one into its own folder beside it (named
                            after the file); an archive holding just one
                            folder isn't nested twice
  gnc-unpack -d DIR FILE…   into DIR instead
  gnc-unpack -l FILE…       only list what's inside

A single compressed file (notes.txt.gz, image.xz, data.zst) is decompressed
next to itself. Nothing is overwritten: an existing folder gets " (2)" etc.
Password-protected archives ask for the password.
```

## gnc-update

Installed as `/usr/local/bin/gnc-update`. More in [../BUILDING.md](../BUILDING.md#8-update-machines-that-are-already-set-up).

```
gnc-update: update everything with one command: the kit, then the system.

  gnc-update            the kit (your clone: git pull + update.sh), then the
                        system (dnf upgrade, Flatpaks)
  gnc-update kit        only the kit: configs, keys, gnc-* commands
  gnc-update system     only the system: sudo dnf upgrade --refresh, flatpak update
  gnc-update --check    only look: is a newer kit there, how many packages
                        and Flatpaks have updates (changes nothing)

The kit comes from your clone of luzikaj/fedora-gnc: the one the last
update ran from (REPO in /etc/onehand/version), or GNC_REPO=~/path, or
~/git/fedora-gnc. No clone yet: it clones it to ~/git/fedora-gnc.
Outside niri (the GNOME work session, a text console) "gnc-update" updates
only the system: the kit writes niri's configs into your home folder and
belongs to your niri account. The login screen is never changed there.
GNC_UPDATE_ANYWHERE=1 gnc-update kit forces the kit anyway.
Every dnf run takes a snapshot first (gnc-snapshots list / undo).
At the end it says whether to reboot (new kernel, Mesa, niri, Dux Shell),
then a big DONE (or CHECK, if something failed): nothing runs after that.
```

## gnc-version

Installed as `/usr/local/bin/gnc-version`. More in [../BUILDING.md](../BUILDING.md).

```
gnc-version: which version of the One-Handed Fedora Remix kit this
system has, and whether a newer one exists.

  gnc-version            installed version, and what's new since (if it can check)
  gnc-version --short    just the installed version
  gnc-version --check    quiet: exit 0 up to date, 10 newer kit available, 2 can't tell
  gnc-version --notify   (at login) a notification when a newer kit exists; once a day
  gnc-version --of DIR   the version of a kit folder (used by the build scripts)

The version is the date and short hash of the kit's Git commit, for example
2026.11.24+719d097 ("-modified" when built from a copy with local changes).
Every way of installing writes it to /etc/onehand/version: the ISO, a run of
fedora-setup.sh and the update package.

Checking for a newer kit, in this order:
  1. your clone of the repo (REPO in /etc/onehand/version, written when you
     update from a clone, or ONEHAND_REPO=~/path/to/fedora-gnc): git fetch
  2. the GitHub CLI, if you're logged in (gh auth login): the repo's main branch
  3. GitHub's public API with curl (no login; the repo is public)
```

## gnc-welcome

Installed as `/usr/local/bin/gnc-welcome`. More in [welcome.md](welcome.md).

```
gnc-welcome: the friendly start of One-Handed Fedora Remix.

  On the live USB: install to disk, connect to Wi-Fi, learn the keys.
  After installing: a one-time checklist (apps, dictation, browser keys,
  screens, updates). Open it again any time from the launcher: "Welcome".

  gnc-welcome            show the menu in this terminal
  gnc-welcome --launch   open it in its own window (used at login)
  gnc-welcome install    go straight to installing (live USB)
```

## gnc-windows

Installed as `/usr/local/bin/gnc-windows`. More in [niri.md](niri.md#finding-a-window).

Key: Mod + ..

```
gnc-windows: find any open window by typing, and jump to it (Mod + .).

Opens a small floating list of every window on every workspace and screen,
the most recently used first, with the cursor already on the window you used
before this one: Mod + . then Enter flips between your last two windows.
Type a few letters of the app, title or workspace ("brave", "obs", "web") to
narrow it down; Up / Down (or Ctrl + t / Ctrl + h) move; Enter jumps;
Backspace on an empty line or Mod + Backspace closes the list.

  gnc-windows          open the list (in its own floating terminal)
  gnc-windows --list   print the list (id, workspace, app, title)
```

## install-jetbrains-toolbox

Installed as the kit's `files/jetbrains/` (not on the PATH).

```
install-jetbrains-toolbox [ROOT]

Installs the latest JetBrains Toolbox App (the launcher for IntelliJ IDEA,
PyCharm, Rider, ...) into ROOT/opt/jetbrains-toolbox, checksum-verified,
with a launcher entry and a `jetbrains-toolbox` command. ROOT defaults to /
(run with sudo); build-spin.sh passes the ISO's staging folder.

On first start, Toolbox sets itself up in ~/.local/share/JetBrains/Toolbox,
updates itself there, and installs the IDEs you pick, per user.
```

## install-lfk

Installed as the kit's `files/lfk/` (not on the PATH). More in [lfk.md](lfk.md).

```
install-lfk: install or upgrade lfk (Kubernetes TUI) from its latest GitHub
release .rpm, verified against the release's checksums.txt. Run with sudo.
```

## install-lorien

Installed as the kit's `files/lorien/` (not on the PATH). More in [lorien.md](lorien.md).

```
install-lorien: install Lorien (infinite-canvas drawing and note-taking app)
from its GitHub release into /opt/lorien, with the `lorien` command and a
launcher entry. The release has no checksum file, so this one is pinned to a
version and its sha256; bump both for a newer release. Run with sudo.
```

## install-luciole

Installed as `/usr/local/bin/install-luciole`.

```
install-luciole: install or upgrade Luciole, Noctalia's file manager (and
Open / Save file picker), from Fyra Labs' Terra repository. Run with sudo.

On Ultramarine Terra is already there. Elsewhere the kit's terra.repo lets
only named packages through (includepkgs): Luciole is added to that list.
```

## install-passenger

Installed as the kit's `files/passenger/` (not on the PATH). More in [passenger.md](passenger.md).

```
install-passenger: install Passenger, a free IDE for C# and .NET (Visual
Studio-like), for you (no root): its latest release from GitHub, checked
against the release's SHA256SUMS, installed by its own install.sh into
~/.local/opt/passenger, with `passenger-ide` and a menu entry. Run as you.
Installed once it updates itself (Help | Check for Updates), so this only
installs when it's missing; --force installs the latest again.
```

## install-rodeo

Installed as `/usr/local/bin/install-rodeo`.

```
install-rodeo: install or upgrade rodeo (two-panel file manager, Midnight
Commander style with Vim keys) from its latest GitHub release .rpm, verified
against the release's .sha256. Run with sudo.
```

## install-termide

Installed as `/usr/local/bin/install-termide`.

```
install-termide: install or upgrade termide (terminal workspace: editor,
two-panel file manager, terminal, git) from its latest GitHub release .rpm,
verified against the release's .sha256. Run with sudo.
```

## install-plugins.sh

Installed as `/usr/local/bin/install-plugins.sh`.

```
install-plugins.sh: yazi's plugins for the kit, or their updates.
  install-plugins.sh [YAZI_CONFIG_DIR]      (default ~/.config/yazi)
split-tabs: two folders side by side, like Midnight Commander
(F3 on / off, F12 other side, F5 copy, F6 move there; docs/yazi.md).
```
