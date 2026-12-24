#!/usr/bin/env python3
"""Write docs/commands.md: every command the kit installs (files/bin/gnc-*
and the files/*/install-* helpers), from each script's own header comment,
with its keys (from the niri config) and the doc page that covers it.

    tools/list-commands.py           rewrite docs/commands.md
    tools/list-commands.py --check   exit 1 if docs/commands.md is out of date (CI)
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "docs" / "commands.md"
NIRI = (ROOT / "files/niri/config.kdl").read_text()

# The doc page that explains each command in context.
DOC = {
    "gnc-breaks": "niri.md#break-reminders",
    "gnc-dojo": "dojo.md", "gnc-dojo-solo": "dojo.md", "gnc-learn": "learn.md",
    "gnc-keyboard-check": "keyboard.md",
    "gnc-monitors": "niri.md", "gnc-second-screen": "niri.md",
    "gnc-snapshots": "snapshots.md",
    "gnc-version": "../BUILDING.md",
    "gnc-update": "../BUILDING.md#8-update-machines-that-are-already-set-up",
    "gnc-login": "login.md",
    "gnc-bootscreen": "login.md#boot-screen",
    "gnc-welcome": "welcome.md",
    "gnc-windows": "niri.md#finding-a-window",
    "install-lfk": "lfk.md",
    "install-passenger": "passenger.md",
    "install-lorien": "lorien.md",
    "gnc-nvidia": "niri.md#nvidia-cards-and-video-codecs",
    "gnc-rust": "rust.md",
    "gnc-resolve": "resolve.md",
    "gnc-steam": "niri.md#steam",
    "gnc-obsidian": "excalidraw.md#in-obsidian",
    "gnc-storage": "niri.md#how-full-the-disks-are",
    "gnc-search": "ghostty-fish.md#finding-files-on-every-disk",
}
# What needs root (sudo), and when.
ROOT_NOTE = {
    "gnc-keyboard-check": "`--fix` asks for sudo; `--firstboot` runs as root (service)",
    "gnc-snapshots": "`setup`, `undo` (sudo); `list` / `files` work as you (wheel group)",
    "gnc-update": "asks for sudo itself; run it as you",
    "gnc-login": "asks for sudo itself; run it as you",
    "gnc-bootscreen": "asks for sudo itself",
    "gnc-nvidia": "`install`, `codecs`, `undo` ask for sudo themselves; run it as you",
    "gnc-rust": "`install` asks for sudo itself (dnf); run it as you",
    "gnc-resolve": "`install`, `fix`, `undo` ask for sudo themselves; run it as you",
    "gnc-steam": "`install` asks for sudo itself (dnf); run it as you",
    "gnc-obsidian": "no, run it as you (plugins go into your vaults)",
    "install-jetbrains-toolbox": "yes (run with sudo)",
    "install-lfk": "yes (run with sudo)",
    "install-passenger": "no, run it as you (asks for sudo only for missing libraries)",
    "install-lorien": "yes (run with sudo)",
}
# Started by themselves (not by you).
AUTO = {
    "gnc-breaks": "`daemon` at every niri login",
    "gnc-monitors": "`--login` at every niri login",
    "gnc-version": "`--notify` once a day after login",
    "gnc-keyboard-check": "`--firstboot` once after installing (onehand-keyboard-firstboot.service)",
    "gnc-snapshots": "`setup` once (onehand-snapshots-setup.service); `dnf-pre` / `dnf-post` by dnf",
    "gnc-welcome": "on the live USB and at the first login",
}
# One line for the table (the full help is in each section).
SUMMARY = {
    "gnc-breaks": "break reminders for the working hand; pause, status, a break now",
    "gnc-dojo": "hands-on niri lessons, checked live (two screens; one-screen course by itself)",
    "gnc-dojo-solo": "the one-screen (laptop) niri lessons",
    "gnc-keyboard-check": "is right-handed Dvorak set everywhere? `--fix` repairs it",
    "gnc-monitors": "screen layout for niri (main / second screen, workspaces)",
    "gnc-second-screen": "send a window to the second screen and back; sleep / wake it",
    "gnc-snapshots": "Btrfs snapshots: list, undo an update, get back a file",
    "gnc-terminal": "Ghostty, or foot when Ghostty can't start (VMs)",
    "gnc-version": "installed kit version; is a newer one available?",
    "gnc-bootscreen": "the boot screen: the kit's logo on dark blue, or Fedora's",
    "gnc-login": "the login screen: the kit's (greetd: Noctalia or text) or back to SDDM / GDM",
    "gnc-update": "update everything: the kit, then the system (dnf, Flatpaks); says when to reboot",
    "gnc-welcome": "the Welcome window: install, first steps, keys, updates",
    "gnc-windows": "find any open window by typing, jump to it",
    "gnc-nvidia": "NVIDIA's driver for this card, GPU video decoding, full codecs, niri's VRAM fix",
    "gnc-rust": "Rust on demand: rustup, rust-analyzer in every editor, bacon beside the editor, mold",
    "gnc-resolve": "DaVinci Resolve from Blackmagic's download, with the libraries and fixes Fedora needs",
    "gnc-steam": "Steam on demand, with the 32-bit libraries and NVIDIA driver it needs",
    "gnc-obsidian": "Obsidian plugins into your vaults: the Excalidraw plugin",
    "install-jetbrains-toolbox": "install / update JetBrains Toolbox (checksum-verified)",
    "install-lfk": "install / update lfk (checksum-verified)",
    "install-passenger": "install Passenger, the C# / .NET IDE, for you (checksum-verified)",
    "install-lorien": "install / update Lorien, the infinite-canvas drawing app (sha256-pinned)",
}
INSTALLED_AT = {
    "install-jetbrains-toolbox": "the kit's `files/jetbrains/` (not on the PATH)",
    "install-lfk": "the kit's `files/lfk/` (not on the PATH)",
    "install-passenger": "the kit's `files/passenger/` (not on the PATH)",
    "install-lorien": "the kit's `files/lorien/` (not on the PATH)",
}


def header(path):
    """The comment block at the top of a script, without '#' and decoration."""
    lines = path.read_text().splitlines()[1:]
    out = []
    for l in lines:
        if not l.startswith("#"):
            break
        t = l[1:]
        t = t[1:] if t.startswith(" ") else t
        if re.fullmatch(r"=+", t.strip()):
            continue
        out.append(t.rstrip())
    while out and not out[0].strip():
        out.pop(0)
    while out and not out[-1].strip():
        out.pop()
    return out


def keys_for(name):
    keys = []
    for m in re.finditer(r'^\s*(\S+)[^\n{]*\{\s*spawn "%s"([^;]*);' % re.escape(name), NIRI, re.M):
        args = " ".join(a.strip('"') for a in m.group(2).split())
        k = m.group(1).replace("Mod+", "Mod + ").replace("period", ".").replace("comma", ",") \
                      .replace("Return", "Enter")
        keys.append(f"{k}" + (f" (`{args}`)" if args else ""))
    return ", ".join(keys)


def summary(name, head):
    first = head[0] if head else ""
    first = re.sub(r"^%s(\s*\[[^\]]*\])?:?\s*" % re.escape(name), "", first).strip()
    if not first and len(head) > 2:
        first = head[2].strip()
    return first.rstrip(".")


def build():
    scripts = sorted((ROOT / "files/bin").glob("gnc-*")) + sorted((ROOT / "files").glob("*/install-*"))
    p = ["# Commands",
         "",
         "Every command One-Handed Fedora Remix adds. The `gnc-*` commands are in",
         "`/usr/local/bin`, so they work in any terminal; the `install-*` helpers stay in",
         "the kit's folder. Each section below is the command's own help text (the",
         "comment at the top of the script). **Generated** by `tools/list-commands.py`;",
         "CI checks this page is current.",
         "",
         "| Command | What it does | Key | Needs sudo | Runs by itself |",
         "|---|---|---|---|---|"]
    sections = []
    for path in scripts:
        name = path.name
        head = header(path)
        doc = DOC.get(name)
        link = f"[`{name}`](#{name})"
        p.append("| " + " | ".join([
            link,
            SUMMARY.get(name) or summary(name, head).replace("|", "\\|"),
            keys_for(name),
            ROOT_NOTE.get(name, "no"),
            AUTO.get(name, ""),
        ]) + " |")
        where = INSTALLED_AT.get(name, f"`/usr/local/bin/{name}`")
        sec = [f"## {name}", "", f"Installed as {where}."
               + (f" More in [{doc.split('#')[0]}]({doc})." if doc else ""), ""]
        if keys_for(name):
            sec += [f"Key: {keys_for(name)}.", ""]
        sec += ["```", *head, "```", ""]
        sections += sec
    p += [""]
    return "\n".join(p + sections)


if __name__ == "__main__":
    text = build()
    if "--check" in sys.argv:
        if not OUT.exists() or OUT.read_text() != text:
            print("docs/commands.md is out of date: run tools/list-commands.py", file=sys.stderr)
            sys.exit(1)
        print("docs/commands.md is current")
    else:
        OUT.write_text(text)
        print(f"Wrote {OUT.relative_to(ROOT)}")
