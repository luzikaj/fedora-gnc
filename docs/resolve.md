# DaVinci Resolve

Blackmagic supports Resolve on Rocky Linux only. `gnc-resolve` installs it on
this kit with the libraries and fixes Fedora needs (free version or Studio):

```
gnc-resolve                # card, Resolve, fixes, missing libraries (changes nothing)
gnc-resolve install        # install or update it, from the download (asks y/N)
gnc-resolve fix            # only the libraries, fixes and launcher entry
gnc-resolve run            # start it from the terminal
gnc-resolve undo           # uninstall it (your projects stay)
```

## Installing

1. NVIDIA card: `gnc-nvidia install`, then reboot. Resolve needs NVIDIA's own
   driver with CUDA; nouveau isn't enough.
2. Download **DaVinci Resolve for Linux** from
   [Blackmagic](https://www.blackmagicdesign.com/products/davinciresolve) (they
   ask you to fill in a form) and leave the zip in Downloads.
3. `gnc-resolve install`. It takes the newest download by itself; for another
   file: `gnc-resolve install FILE`.
4. Start **DaVinci Resolve** from the launcher.

**Updating:** download the new version and run `gnc-resolve install` again.
Updating without it brings back Resolve's old GLib; `gnc-resolve fix` repairs that.

## What it fixes

| Problem on Fedora | What `gnc-resolve` does |
|---|---|
| The installer says zlib and others are missing | skips its package check, installs the libraries from Fedora |
| `undefined symbol: g_once_init_leave_pointer` | moves Resolve's older GLib to `/opt/resolve/libs/gnc-disabled`, so it uses Fedora's |
| `libcrypt.so.1` missing | `libxcrypt-compat` |
| Crashes in Fedora's newer Python | installs Python 3.11 beside it |
| "GPU memory full" on laptops with two cards | X11 + GLX, window and CUDA on the NVIDIA card |

## Clips that don't open

The free version on Linux can't read H.264, H.265 or AAC: most phone, camera
and screen recordings show as "Media Offline" or have no sound. Convert them
first (the files get much bigger):

```
ffmpeg -i clip.mp4 -c:v dnxhd -profile:v dnxhr_hq -pix_fmt yuv422p -c:a pcm_s16le clip.mov
```

## It doesn't start

1. `gnc-resolve` shows what's missing, `gnc-resolve fix` puts it in.
2. The crash mentions Python: `GNC_RESOLVE_PY311=1 gnc-resolve run`.
3. Dragging a clip closes X11 apps in niri: an old bug in xwayland-satellite,
   since fixed; `gnc-update` brings the newer version.
4. The log: `~/.local/share/DaVinciResolve/logs/`.
