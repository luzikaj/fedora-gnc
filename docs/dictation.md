# Dictation (Voxtype)

**Mod + c**, talk, **Mod + c** again (or **Mod + i**): the text is typed into
the window you're in, in Polish or English. It runs offline with Whisper, the
speech model behind most good dictation today, through
[Voxtype](https://github.com/peteonrails/voxtype). It replaced Speech Note for
dictation because that recognised less and took long to type the text in;
Speech Note still reads the clipboard aloud (Mod + a, Mod + x stops).

```
gnc-dictate status     # Voxtype, its service, model and settings
gnc-dictate install    # install or update Voxtype (setup and gnc-update do it once)
gnc-dictate undo       # remove it; Mod + c goes back to Speech Note
```

## How it's set up

- Voxtype's release RPM (about 530 MB: builds for every CPU and GPU), checked
  against its release signature before it's installed.
- A service waits in the background with the model loaded, so dictation starts
  at once.
- Text is typed with wtype, which doesn't depend on the keyboard layout:
  Polish letters come out right with dvorak_r_pl too. If typing fails, the
  text lands in the clipboard (Ctrl + v).
- Settings: `~/.config/voxtype/config.toml`. The kit writes Polish + English
  and the multilingual **small** model (about 470 MB). Every other option has
  Voxtype's default; all of them are listed in `/etc/voxtype/config.toml`, or
  change them with `voxtype configure`.

## Better or faster

| Change in config.toml | Effect |
|---|---|
| `model = "medium"` | more accurate, slower (1.5 GB); then `gnc-dictate install` downloads it |
| `model = "base"` | faster, less accurate (good for an old laptop) |
| `language = "pl"` | Polish only: a little more accurate if you never dictate English |

After a change: `systemctl --user restart voxtype`.

**NVIDIA / AMD graphics:** `voxtype setup gpu --enable` switches to the
Vulkan build; then even `model = "large-v3-turbo"` (the most accurate) is fast.

## It doesn't work

1. `gnc-dictate status`, then `voxtype setup check`.
2. Nothing typed: is `wtype` installed? The text is also in the clipboard.
3. Its log: `journalctl --user -u voxtype -e`.
