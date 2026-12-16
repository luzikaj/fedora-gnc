# Passenger (C# / .NET IDE)

[Passenger](https://github.com/Zaneris/passenger) is a free, open-source (MIT)
IDE for C# and .NET that looks and works like Visual Studio: solution
explorer, build, run, debugger, NuGet, git. The kit installs it for you and it
uses the kit's .NET 10 SDK (`dotnet`).

## Starting it

- From the launcher (Mod + Space): **Passenger**.
- From a terminal: `passenger-ide` or `passenger-ide ~/src/MyApp` (a folder or a
  `.sln` file).

It is an X11 app, so niri runs it through xwayland-satellite; windows, focus
and Mod + e h t d work as usual.

## Keys

Passenger uses **Visual Studio's keys** by default (Settings → Keymap can
switch to VS Code's). Its keys can't be remapped one by one, so they are not
moved to e h t d. The ones worth learning are on F-keys, which are easy to
reach with the right hand, for example (as in Visual Studio):

| Key | Does |
|---|---|
| F5 | Run with the debugger |
| Ctrl + F5 | Run without it |
| F9 | Breakpoint on / off |
| F10 / F11 | Step over / into |
| F12 | Go to definition |

The kit's sticky Right Ctrl and Right Shift help with the rest (tap, then the
key).

## Updates

Passenger updates itself (it was installed with its own `install.sh`):
**Help → Check for Updates**. `gnc-update` only installs it when it's
missing. To install the latest again yourself:

```sh
bash ~/git/fedora-gnc/files/passenger/install-passenger --force
```

The download (about 280 MB) is checked against
the release's `SHA256SUMS` before anything is installed.

## Where things are

| What | Where |
|---|---|
| The program | `~/.local/opt/passenger` |
| The command | `~/.local/bin/passenger-ide` |
| Settings | `~/.local/share/Passenger` |

To remove it: `~/.local/opt/passenger/install.sh --uninstall`. To stop the kit
installing it on a new machine, set `INSTALL_PASSENGER=false` in
`fedora-setup.sh`.
