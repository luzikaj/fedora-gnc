# niri: the desktop

niri arranges windows as **columns on an endless horizontal strip**. Each
monitor has its own **vertical stack of workspaces**. The desktop shell (Dux
or Noctalia: `gnc-shell dux|noctalia`, same keys) adds the bar,
launcher, notifications, clipboard history, lock screen and settings.

Every shortcut is **Mod + one key** (Mod = hold Right Alt). None needs Shift.
Keycap positions are in [brackets] (QWERTY).

**Mod + Insert** shows all of them on screen, and the wallpaper is a cheat sheet.

Config: `~/.config/niri/config.kdl` (shortcuts), `onehand-rules.kdl`
(where apps open), `onehand-monitors.kdl` (screens, written at login).

## Go: home row

| Mod + | Action | Keycap |
|---|---|---|
| `e` | focus column left | [G] |
| `h` | focus window below (or the next workspace) | [H] |
| `t` | focus window above (or the previous workspace) | [J] |
| `d` | focus column right | [K] |
| `k` | window floating on/off | [;] |
| `j` | **switch focus between floating and tiled windows** (floating ones sit on top) | [5] |
| `-` | overview of all workspaces | ['] |
| Enter | new terminal (Ghostty; foot if Ghostty can't start, e.g. in a VM) | |

## Move: the row above

| Mod + | Action | Keycap |
|---|---|---|
| `o` | move column left | [T] |
| `r` | move window down (into the next workspace at the end) | [Y] |
| `s` | move window up (into the previous workspace at the end) | [U] |
| `u` | move column right | [I] |
| `Shift` + `e` | column all the way to the left edge (first in the workspace) | [G] |
| `Shift` + `d` | column all the way to the right edge (last in the workspace) | [K] |
| `y` | fullscreen | [O] |
| `b` | maximize column | [P] |
| `;` | pull the window on the left into this column | [[] |
| `=` | push this window out to the right | []] |
| `\` | fullscreen | [\\] |

## Workspaces and the launcher: bottom row

| Mod + | Action | Keycap |
|---|---|---|
| `n` | workspace up | [N] |
| `w` | workspace down | [M] |
| `v` | send column to the workspace up | [,] |
| `g` | send column to the workspace down | [.] |
| `'` | **launcher**: type an app's name, Enter | [/] |
| `.` | **find a window**: every open window, the last used first; type, Enter (see below) | [R] |
| PgUp | back to the previous workspace | |

## Size and panels: number row

| Mod + | Action | Keycap |
|---|---|---|
| `l` | cycle column width (⅓, ½, ⅔, full) | [6] |
| `m` | narrower by 10% | [7] |
| `f` | wider by 10% | [8] |
| `p` | centre the column | [9] |
| `/` | tabbed column on/off | [0] |
| `[` | notification centre | [-] |
| `]` | clipboard history | [=] |
| Backspace | close the window | |

## One main screen, a second screen beside it

You work on **one screen**: the main one (the ASUS, in front, or a laptop's
own). niri's scrolling strip makes one screen enough: windows sit side by
side and Mod + `e` / `d` scroll between them. All four workspaces live there,
top to bottom, and apps open on theirs by themselves:

| Workspace | Opens there |
|---|---|
| `code` | Zed, Ghostty / foot, JetBrains IDEs |
| `web` | nothing by itself: browsers open on the workspace you're on, next to your window |
| `notes` | Obsidian |
| `vm` | virt-manager, VM windows, GNOME Boxes |
| (any) | Speech Note, volume mixer, picture-in-picture, file pickers and JetBrains Toolbox float above everything |

The **second screen** (the BenQ) has no workspaces of its own. It shows the
**wallpaper, your cheat sheet with every shortcut**, until you send something
there to keep beside your work: a meeting, a video, documentation, a dashboard.

| Mod + | Action |
|---|---|
| End | **send this window to the other screen.** From the main screen: moves the window there (waking the screen if it's asleep) and keeps you on the main screen. From the second screen: brings the window back. |
| `q` [E] | put the second screen to sleep / wake it (asleep, its windows come back to the main screen) |
| Home | move the focus to the other screen (to scroll or type there) |
| `z` [D] | send the whole workspace to the other screen |

The mouse pointer follows the keyboard focus to the other screen.

**Prefer both screens in use all the time?** Put `ONEHAND_LAYOUT=split` in
`~/.config/environment.d/onehand.conf` and log in again: the main screen then
holds `code` and `vm`, the second `web` and `notes`, and it stays awake.
`ONEHAND_SECOND_SCREEN=on-demand` keeps the second screen asleep from login
and whenever it's empty, waking it only for Mod + End. After plugging in a screen, run
`gnc-monitors`.

### Resolution and scale

Leave the **resolution** at each screen's native one (niri picks it by itself)
and make text bigger or smaller with the **scale**: niri scales sharply, also
in steps like 1.25. A good start: 24″ 1080p and 27″ 1440p at scale 1 (1.25 if
text feels small), 27″ 4K at 1.5, the 14″ laptop (1080p) at 1.25.

`gnc-monitors` writes `~/.config/niri/onehand-monitors.kdl` at every login, so
don't edit that file; set these in `~/.config/environment.d/onehand.conf`:

```
ONEHAND_MAIN_SCALE=1.25
ONEHAND_MAIN_MODE=2560x1440@143.912     # only to pick a mode other than the best one
ONEHAND_SECOND_SCALE=1
ONEHAND_SECOND_MODE=
```

Then log in again; `gnc-monitors` places the screens side by side for the
sizes they end up with. `MAIN_*` also apply when there's only one screen (the
laptop). `gnc-monitors --modes` lists each screen's size, resolutions (`*` in
use, `+` the screen's preferred) and current scale. To try a value without
logging out: `ONEHAND_MAIN_SCALE=1.25 gnc-monitors` (it lasts until the next
login).

### Second screen turned on its side (portrait)

Turn the BenQ upright, then add to `~/.config/environment.d/onehand.conf`:

```
ONEHAND_SECOND_ROTATE=90      # or 270 if the picture comes out upside down
```

and run `gnc-monitors` (it reads that file itself; no need to log in again,
and `gnc-update` keeps it). It turns the picture and places the
screens again: the tall BenQ beside the ASUS, the ASUS centred against it. To
try first: `ONEHAND_SECOND_ROTATE=90 gnc-monitors`. Back to upright: remove the
line and run `gnc-monitors`.

The cheat sheet has a **portrait version** for it:
`~/Pictures/Wallpapers/onehanded-remix-portrait-1440x2560.png` (and
`-1080x1920` for a 1080p screen, which the BenQ is). Set it on the BenQ only in
the shell's wallpaper settings (Mod + PgDn, per-monitor choice).

## Voice (Voxtype dictation, Speech Note reading)

| Mod + | Action | Keycap |
|---|---|---|
| `c` | dictate into the focused window; again: stop and type it ([dictation.md](dictation.md)) | [L] |
| `i` | stop dictating | [B] |
| `a` | read the clipboard aloud | [F] |
| `x` | stop reading / cancel | [C] |

Details: [dictation (Voxtype)](dictation.md), [Speech Note](speech-note.md) for reading aloud.

## System, audio, screenshots

| Keys | Action |
|---|---|
| Mod + Insert | show every shortcut |
| Mod + Delete | lock the screen |
| Mod + F8 | **power menu**: `L` lock, `S` suspend, `X` log out, `R` reboot, `P` power off (hold the letter a moment to confirm); Esc closes |
| Mod + PgDn | shell settings: Dux or Noctalia (wallpaper, display, theme…) |
| Mod + ↑ / ↓ | volume up / down (also on the lock screen) |
| Mod + ← | mute on/off |
| Mod + → | play / pause |
| Mod + F9 | **screenshot of the focused window** |
| Mod + F10 | **screenshot of a selected area** |
| Mod + F12 | **screenshot of the whole screen** (each one is saved in ~/Pictures/Screenshots and copied to the clipboard) |
| Mod + F11 | audio devices (speakers, headphones, microphone) |
| Mod + F3 | screenshots gallery (swayimg, [swayimg.md](swayimg.md)) |
| Mod + F6 | files: Luciole ([luciole.md](luciole.md)); Thunar when it isn't installed |
| Mod + F7 | passwords: KeePassXC ([keepassxc.md](keepassxc.md)) |
| Mod + `,` | pause the break reminders for an hour; again: back on (see below) [V] |
| Mod + F4 | force-close an app that won't close (a stretch on purpose; Pause too, where there is one) |
| Mod + F5 | pass all keys to the app (for remote desktops, VMs); press again to get them back (Scroll Lock too, where there is one) |
| Mod + mouse wheel | workspace up / down |

Media, volume and brightness keys on the keyboard work as usual, with an
on-screen display from the shell (Dux or Noctalia).

Screenshots are saved in `~/Pictures/Screenshots` and copied to the clipboard.

## Finding a window

**Mod + .** opens a small list of every open window, on every workspace and
both screens, **the last used first**. The cursor already sits on the window
you used before this one, so **Mod + . then Enter** flips between your last two
windows. Otherwise type a few letters of the app, title or workspace (`brave`,
`obs`, `web`) and press Enter. Up / Down (or Ctrl + t / Ctrl + h) move through
the list; Backspace on an empty line closes it.

## Break reminders

One hand does all the work, so it gets regular rests:

- every **25 minutes of use**: a **20-second micro break**, a notification with
  one short exercise (shake your hand loose, spread your fingers, look far away);
- every **third** break: a **5-minute break** in a small window with a countdown.
  Enter: done · `p`: remind me in 5 minutes · Backspace: skip this one.

Stepping away counts: **2 minutes** without touching the keyboard or mouse
restart the 25 minutes, and **5 minutes** away (or a locked screen) count as the
long break. **Mod + ,** pauses the reminders for an hour (a meeting, a deadline);
press it again to turn them back on. `gnc-breaks status` shows the time to
the next break.

Settings, in `~/.config/environment.d/onehand.conf` (then log in again):

```
ONEHAND_BREAK_EVERY=25           # minutes of use between breaks
ONEHAND_BREAK_SECONDS=20         # micro break length
ONEHAND_LONG_BREAK_EVERY=3       # every Nth break is long (0 = never)
ONEHAND_LONG_BREAK_MINUTES=5
ONEHAND_BREAK_PAUSE_MINUTES=60   # how long Mod + , pauses them
ONEHAND_BREAKS=off               # no reminders at all
```

## Automatic lock

The screen locks by itself after **5 minutes** without keyboard or mouse, the
screens turn off after **10**, and it always locks before suspend (lid closed,
power menu). Unlocking needs your password. A video playing keeps it awake.
Lock right away: **Mod + Delete** (or `gnc-lock`).

Other times: in `~/.config/environment.d/onehand.conf`

```
ONEHAND_LOCK_MINUTES=10
ONEHAND_SCREEN_OFF_MINUTES=15
```

then log out and back in (`0` turns that part off). `gnc-lock status` shows
whether it runs.

While the automatic lock is on, `gnc-lock daemon` also sets the GNOME
screensaver's `lock-enabled` setting to `true`, so apps that read it (such as
Chrome's device-trust screen-lock signal) see that the screen locks, even
though niri isn't GNOME. With `ONEHAND_LOCK_MINUTES=0` it's set to `false`.

## USB sticks and SD cards

They mount by themselves when you plug them in: **udiskie** runs in the
background (niri starts it at login) and shows a notification with the place,
`/run/media/<you>/<name of the stick>`. yazi, Thunar and the terminal see it
there; Thunar also lists it in its sidebar.

Before you pull it out, unmount it so everything is written:

```
udiskie-umount -a          # every stick (or: udiskie-umount /run/media/<you>/<name>)
```

or click udiskie's tray icon (it shows only while a stick is in), or the
eject icon in Thunar's sidebar. An encrypted stick asks for its password.
Not mounting? Check that udiskie runs: `pgrep -a udiskie`; start it by hand
with `udiskie --automount --notify --smart-tray &`.

## How full the disks are

```
gnc-storage        # one table: each disk and USB stick, size, used, free, a bar
gdu ~              # what takes the space, folder by folder (q quits, ? help)
duf                # another table view, with more detail
```

`gnc-storage` shows a partition once even when it's mounted in several places
(the system's `/` and `/home` share one), colours the bar yellow from 75 % and
red from 90 %, and says what to clean when a disk is almost full.

## Partitions: Disks

**Disks** (launcher: Mod + ', type "disks") shows every drive as a bar of its
partitions. Click a drive on the left, then a partition:

- **⚙ (below the bar)**: format, resize, edit the label, check the file system.
- **+**: a new partition in free space; **−**: delete the partition.
- **▶ / ■**: mount / unmount.
- **⋮ (top right)**: the whole drive: format it (wipes it), SMART health and
  self-test, benchmark, make or restore a disk image.

It asks for your password when it changes something. If nothing happens when
you click Format or Delete (no password box appears), nothing in the session
shows password prompts: start it from a terminal instead, `sudo gnome-disks`.

In the terminal (TUI): **cfdisk** (installed with the system):

```
lsblk -o NAME,SIZE,FSTYPE,LABEL,MOUNTPOINTS   # which drive is which
sudo cfdisk /dev/nvme1n1                      # that drive's partitions
```

↑ ↓ pick a partition, ← → pick a button at the bottom (New, Delete, Resize,
Type), Enter does it. Nothing changes until **Write** (type `yes`); **Quit**
leaves without changing anything. cfdisk only edits the partition table; make
the file system afterwards, e.g. `sudo mkfs.btrfs -L data /dev/nvme1n1p1`
(or format the partition in Disks).

Before you format or delete: check the drive's name and size in the left list
(in cfdisk: at the top) twice, and unmount it first. `gnc-drives` (below) mounts internal drives
under /drives; after reformatting one, run `gnc-drives auto` again.

## Internal drives (second SSD, data disk)

A drive built into the computer (not USB) isn't mounted at boot unless it's in
`/etc/fstab`. `gnc-drives` adds them for you:

```
gnc-drives          # what's there, and what would happen to each partition
gnc-drives auto     # add them (asks y/N first), mount them now
gnc-drives undo     # take out what gnc-drives added
```

Each data partition gets a planet of its own in `/drives`: `/drives/mars`,
`/drives/jupiter`…
(short to type, and the same drive always lands on the same planet). It's
mounted when first opened, skipped quietly at boot if the drive is gone, and
added to the file managers' sidebar as "mars (Data)". Prefer `/drives/<label>`?
`ONEHAND_DRIVES_NAMES=labels gnc-drives auto`. Left
alone, always: the disk the system runs from, **any disk with Windows on it**
(recognised by Windows' own partitions, the "System Reserved" boot partition of older disks, or BitLocker), USB sticks (udiskie's
job), EFI and swap partitions, encrypted (LUKS) ones, and anything already in
`/etc/fstab`. The old file is kept as `/etc/fstab.bak.<date-time>`.

- NTFS and exFAT drives belong to you. A Linux drive (ext4, btrfs, xfs) keeps
  its own owners: can't write? `sudo chown $USER: /mnt/<name>`.
- An NTFS drive Windows left in "fast startup" or hibernation won't mount:
  shut Windows down fully (Shift + Shut down), or turn fast startup off.
- Already added under other names? `gnc-drives undo`, then `gnc-drives auto`.

## NVIDIA cards and video codecs

Fedora comes with nouveau (the open NVIDIA driver: slow, no CUDA) and with
`ffmpeg-free` (no H.264 / HEVC / AAC encoders, some videos won't play).
`gnc-nvidia` puts in NVIDIA's own driver and the full codecs from RPM Fusion:

```
gnc-nvidia            # the card, which driver it needs, what's installed (changes nothing)
gnc-nvidia install    # driver + GPU video decoding + full codecs + niri's VRAM fix (asks y/N)
gnc-nvidia codecs     # only the codecs (any machine, NVIDIA or not)
gnc-nvidia undo       # back to nouveau (codecs stay)
```

- **Which driver:** RTX 20 / GTX 16 and newer get the current one
  (`akmod-nvidia`); GTX 9xx / 10xx (Maxwell, Pascal) and Volta the 580xx
  branch, the last NVIDIA makes for them. Older cards stay on nouveau.
  `install --current` / `install --580xx` overrides the guess.
- **Build:** akmods builds the driver for the kernel (a few minutes) and again
  after every kernel update. `gnc-nvidia install` waits for the first build and
  says DONE only when it's there; reboot then.
- **Secure Boot on:** it asks for a one-time password, and at the next boot a
  blue screen asks to **Enroll MOK** → Continue → Yes → that password (arrows +
  Enter). Skip it and the driver doesn't load.
- **niri's VRAM fix** (from niri's wiki): an NVIDIA profile in
  `/etc/nvidia/nvidia-application-profiles-rc.d/` so niri uses ~100 MiB of
  video memory instead of up to ~1 GiB.
- Every dnf run takes a snapshot, so `gnc-snapshots undo` takes it back too.

## Steam

Steam isn't preinstalled; `gnc-steam` puts it in with what it needs to run:

```
gnc-steam             # what's installed and what's missing (changes nothing)
gnc-steam install     # RPM Fusion, Steam, 32-bit libraries, xwayland-satellite (asks y/N)
```

- **NVIDIA card without NVIDIA's driver:** it runs `gnc-nvidia install` first
  (that one asks too), then adds the driver's 32-bit half. Reboot afterwards.
- **"Versions don't match" from dnf:** `gnc-update`, reboot, and run it again.
- **Disk space:** games live in `~/.local/share/Steam`, inside your home, so the
  hourly home snapshots keep a deleted game's space in use for up to 2 weeks.
- **Remove:** `sudo dnf remove steam` (your games stay).
- **Extras** (not installed): `sudo dnf install gamescope mangohud gamemode`.

## File dialogs (Open / Save as)

They come from Luciole (Noctalia's file manager) or, without it, the GTK portal, and float in the middle of the screen. GNOME's
portal, niri's default, needs Nautilus for them, which the kit doesn't
install, so `~/.config/xdg-desktop-portal/niri-portals.conf` sends them to
GTK. A dialog doesn't open? `systemctl --user restart xdg-desktop-portal`,
then try again; still nothing: `journalctl --user -u xdg-desktop-portal -b`.

## Changing it

Put your own keys, window rules and includes in **`~/.config/niri/local.kdl`**.
`config.kdl` reads it last, so what you set there overrides the kit, and
`gnc-update` never touches it (it replaces `config.kdl`, keeping the old one as
`config.kdl.bak.<date>`). An `include` line you added to `config.kdl` yourself,
such as `include "work-session.kdl"`, is moved to `local.kdl` by the next
`gnc-update`, so it isn't lost.

niri reloads its config as soon as you save, and `niri validate` checks it for
mistakes. Each shortcut's `hotkey-overlay-title` is the text Mod + Insert shows.
