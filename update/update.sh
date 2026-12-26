#!/usr/bin/env bash
#
# update.sh — bring your current one-handed Fedora + niri system up to
# One-Handed Fedora Remix: terminal fallback (foot), sticky-key timeout, keyboard check,
# shortcut guides, development tools (Python, .NET, JetBrains Toolbox), sticky keys, two monitors, window rules, dictation (Speech Note),
# Ghostty with fish, the new wallpaper and the One-Handed Fedora Remix name/logo.
#
# Usage (as your normal user, not with sudo; it asks for sudo itself):
#   tar xzf onehand-update.tar.gz && cd onehand-update
#   ./update.sh --dry-run    # show what it would do
#   ./update.sh
#
# Or from a Git copy of the repo: git pull && update/update.sh (it builds the
# package from the repo first).
#
# Safe to re-run. Every file it replaces is kept as <file>.bak.<date>.
# If the new niri config doesn't validate, your old one is put back.

set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
F="$HERE/files"
STAMP="$(date +%Y%m%d-%H%M%S)"
DRY=false
[[ "${1:-}" == "--dry-run" ]] && DRY=true

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
ok()   { printf '    \033[32m✓\033[0m %s\n' "$*"; }
warn() { printf '    \033[33m!\033[0m %s\n' "$*" >&2; }
run()  { if $DRY; then printf '    [dry-run] %s\n' "$*"; else "$@"; fi; }

# put SRC DEST [sudo] [mode]: copy, backing up a different file that was there
put() {
    local src="$1" dest="$2" s="${3:-}" mode="${4:-644}"
    if $DRY; then printf '    [dry-run] copy %s -> %s\n' "${src#"$F"/}" "$dest"; return 0; fi
    $s mkdir -p "$(dirname "$dest")"
    if [[ -e "$dest" ]] && ! $s cmp -s "$src" "$dest"; then
        $s cp -a "$dest" "$dest.bak.$STAMP"; warn "backed up $dest -> $dest.bak.$STAMP"
    fi
    $s install -m "$mode" "$src" "$dest"
}

[[ $EUID -ne 0 ]] || { echo "Run as your normal user (not with sudo)." >&2; exit 1; }
# Run from a Git copy of the repo (update/update.sh)? Build the update package
# from it first, then run that: the package has a few generated pieces.
if [[ ! -d "$F/niri" && -x "$HERE/../tools/make-update-package.sh" && -d "$HERE/../files/niri" ]]; then
    echo "Running from the repo: building the update package first…"
    "$HERE/../tools/make-update-package.sh" >/dev/null || { echo "Couldn't build the update package." >&2; exit 1; }
    unpack="$(mktemp -d)"
    tar -xzf "$HERE/../dist/onehand-update.tar.gz" -C "$unpack"
    # Remember the clone, so gnc-version can check it for newer kits.
    export ONEHAND_REPO_DIR="$(cd "$HERE/.." && pwd)"
    exec "$unpack/onehand-update/update.sh" "$@"
fi
[[ -d "$F/niri" ]] || { echo "Run this from the unpacked update package or the repo's update/ folder (files/ is missing)." >&2; exit 1; }
$DRY || sudo -v

# ------------------------------------------------------------------ 1. packages
# A repository that can't be reached right now (a mirror service down, an
# offline network) is skipped instead of stopping the whole update.
DNF_SKIP="--setopt=skip_if_unavailable=True"

# ------------------------------------------------------------------ version
NEW_VERSION="$(sed -n 's/^VERSION=//p' "$HERE/VERSION" 2>/dev/null || true)"
OLD_VERSION="$(sed -n 's/^VERSION=//p' /etc/onehand/version 2>/dev/null || true)"
echo
echo "    Fedora GNC kit: ${OLD_VERSION:-(no version recorded)} -> ${NEW_VERSION:-unknown}"

step "1/10  Packages: fish, zoxide, ydotool, Speech Note, TickTick"
run sudo dnf $DNF_SKIP install -y --skip-unavailable fish zoxide fzf ydotool jq kbd-legacy foot swayidle
if command -v flatpak >/dev/null; then
    run sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true
    run sudo flatpak install -y --noninteractive flathub net.mkiol.SpeechNote \
        || warn "Speech Note didn't install; later: flatpak install flathub net.mkiol.SpeechNote"
    # TickTick: to-do lists (from the launcher), synced and shared, Android app too
    run sudo flatpak install -y --noninteractive flathub com.ticktick.TickTick \
        || warn "TickTick didn't install; later: flatpak install flathub com.ticktick.TickTick"
else
    warn "flatpak missing; dictation needs Speech Note from Flathub"
fi

# ------------------------------------------------------------------ 2. development
step "2/10  Development tools: Python 3, .NET 10, JetBrains Toolbox, lfk, rodeo, termide, Lorien, Passenger, yazi, Helix, Geany, virt-manager; Helium, Rune and Mango removed"
run sudo dnf $DNF_SKIP install -y --skip-unavailable python3 python3-devel python3-pip pipx uv dotnet-sdk-10.0 \
    libXtst libXi libXrender xcb-util-keysyms gtk3 curl jq
if $DRY; then
    printf '    [dry-run] download and verify the latest JetBrains Toolbox into /opt/jetbrains-toolbox\n'
else
    sudo bash "$F/jetbrains/install-jetbrains-toolbox" || warn "JetBrains Toolbox didn't install; run files/jetbrains/install-jetbrains-toolbox with sudo later"
fi
if rpm -q helium-bin >/dev/null 2>&1; then run sudo dnf $DNF_SKIP remove -y helium-bin; fi
# Firefox stays off, also through version upgrades (the desktop's package
# groups would put it back), as long as Brave or Chrome is there.
if rpm -q brave-browser google-chrome-stable brave-browser-nightly 2>/dev/null | grep -v 'not installed' >/dev/null; then
    if ! $DRY; then
        sudo mkdir -p /etc/dnf/libdnf5.conf.d
        sudo tee /etc/dnf/libdnf5.conf.d/20-onehand-no-firefox.conf >/dev/null <<'NOFF'
[main]
# Firefox stays off (the kit uses Brave and Chrome). Without this, a version
# upgrade puts it back: the desktop's package groups include it.
# Want Firefox after all? Delete this file, then: sudo dnf install firefox
excludepkgs=firefox
NOFF
    fi
    if rpm -q firefox >/dev/null 2>&1; then run sudo dnf $DNF_SKIP remove -y firefox; fi
fi
if compgen -G "/etc/yum.repos.d/_copr:copr.fedorainfracloud.org:imput:helium.repo" >/dev/null; then
    run sudo dnf $DNF_SKIP copr remove -y imput/helium || warn "couldn't turn off Helium's COPR"
fi
ok "python3, uv, pipx, dotnet, jetbrains-toolbox (launcher: JetBrains Toolbox)"

# lfk: Kubernetes TUI with the one-handed keys (e h t d)
if $DRY; then
    printf '    [dry-run] download and verify the latest lfk .rpm, dnf install it\n'
else
    sudo bash "$F/lfk/install-lfk" || warn "lfk didn't install; run files/lfk/install-lfk with sudo later"
fi
put "$F/lfk/config.yaml" "$HOME/.config/lfk/config.yaml"
ok "lfk: e h t d to move, ? for every key (docs: lfk.md)"

# rodeo: two-panel file manager (mc style), keys e h t d + mc's F-keys
if $DRY; then
    printf '    [dry-run] download and verify the latest rodeo .rpm, dnf install it\n'
else
    sudo bash "$F/rodeo/install-rodeo" || warn "rodeo didn't install; run files/rodeo/install-rodeo with sudo later"
fi
put "$F/rodeo/config.toml" "$HOME/.config/rodeo/config.toml"
ok "rodeo: e h t d, F-keys like mc, F1 for every key (docs: rodeo.md)"

# termide: terminal workspace; the kit's Ctrl + F-key panel keys (its config
# file also holds your own Settings changes, so it's only created once)
if $DRY; then
    printf '    [dry-run] download and verify the latest termide .rpm, dnf install it\n'
else
    sudo bash "$F/termide/install-termide" || warn "termide didn't install; run files/termide/install-termide with sudo later"
fi
[[ -e "$HOME/.config/termide/config.toml" ]] || put "$F/termide/config.toml" "$HOME/.config/termide/config.toml"
ok "termide: Ctrl + p for every action, Ctrl + F-keys for panels (docs: termide.md)"

# Lorien: infinite-canvas drawing and notes (pinned release, sha256-checked)
if $DRY; then
    printf '    [dry-run] install Lorien in /opt/lorien if it is missing or older\n'
else
    sudo bash "$F/lorien/install-lorien" || warn "Lorien didn't install; run files/lorien/install-lorien with sudo later"
fi
ok "Lorien: launcher \"lorien\" (docs: lorien.md)"

# Passenger: C# / .NET IDE, installed for you once; it updates itself after that
if $DRY; then
    printf '    [dry-run] install Passenger in ~/.local/opt/passenger if it is missing\n'
else
    bash "$F/passenger/install-passenger" || warn "Passenger didn't install; run files/passenger/install-passenger later"
fi
ok "Passenger: passenger-ide (C# / .NET IDE; docs: passenger.md)"

# Voxtype: dictation on Mod + c (Whisper, offline). Installed once; afterwards
# gnc-dictate install updates it to a newer release.
if $DRY; then
    printf '    [dry-run] install Voxtype (signed RPM), its model and service if missing\n'
elif ! command -v voxtype >/dev/null; then
    GNC_YES=1 bash "$F/bin/gnc-dictate" install || warn "Voxtype didn't install; run gnc-dictate install later"
fi
ok "Dictation: Mod + c talk, Mod + c again types it (Voxtype; docs: dictation.md)"

# Luciole: Noctalia's file manager (Mod + F6) and the Open / Save windows.
# Its config.toml is the kit's (your Settings changes live in settings.toml).
if $DRY; then
    printf '    [dry-run] install Luciole from Terra, set its keys, open folders with it\n'
else
    sudo bash "$F/luciole/install-luciole" >/dev/null || warn "Luciole didn't install (Terra unreachable?); run gnc-update kit later"
    bash "$F/luciole/put-config.sh" "$F/luciole/config.toml"
    systemctl --user try-restart xdg-desktop-portal.service 2>/dev/null || true
fi
ok "Luciole: Mod + F6, Ctrl + e / d up / into a folder (docs: luciole.md)"

# yazi: file manager with the one-handed keys (y in the terminal)
run sudo dnf $DNF_SKIP copr enable -y lihaohong/yazi
run sudo dnf $DNF_SKIP install -y --skip-unavailable yazi poppler-utils ffmpegthumbnailer 7zip ImageMagick fd-find ripgrep
put "$F/yazi/keymap.toml" "$HOME/.config/yazi/keymap.toml"
$DRY || bash "$F/yazi/install-plugins.sh" || warn "yazi: the two-pane plugin didn't download (no internet?); gnc-update kit later"

# Starship: the fish prompt (folder, git status, Kubernetes context, time)
run sudo dnf $DNF_SKIP copr enable -y chronoscrat/starship
run sudo dnf $DNF_SKIP install -y --skip-unavailable starship
put "$F/starship/starship.toml" "$HOME/.config/starship.toml"
# The same prompt in bash and zsh: bash through /etc/profile.d; zsh doesn't read
# that for every terminal, so ~/.zshrc gets one line (if zsh is your shell).
put "$F/starship/onehand-starship.sh" /etc/profile.d/onehand-starship.sh sudo
if [[ "${SHELL:-}" == */zsh || -f "$HOME/.zshrc" ]] && ! grep -qs 'starship init zsh' "$HOME/.zshrc"; then
    if $DRY; then printf '    [dry-run] add the Starship line to ~/.zshrc\n'
    else printf '\n# One-Handed Fedora Remix: Starship prompt (~/.config/starship.toml)\ncommand -v starship >/dev/null && eval "$(starship init zsh)"\n' >> "$HOME/.zshrc"
    fi
fi
# fastfetch: system summary with the kit's logo
run sudo dnf $DNF_SKIP install -y --skip-unavailable fastfetch chafa ImageMagick
# Thunar: graphical file manager (tumbler: picture thumbnails)
run sudo dnf $DNF_SKIP install -y --skip-unavailable Thunar tumbler
# Ark (archives, also from Thunar's right-click menu) and VLC (video, audio)
run sudo dnf $DNF_SKIP install -y --skip-unavailable thunar-archive-plugin ark vlc bsdtar 7zip
# Visual Studio Code from Microsoft's repo
if ! $DRY && [[ ! -f /etc/yum.repos.d/vscode.repo ]]; then
    sudo curl -fsSL -o /etc/yum.repos.d/vscode.repo https://packages.microsoft.com/yumrepos/vscode/config.repo \
        || warn "couldn't add Microsoft's VS Code repo (network?)"
fi
run sudo dnf $DNF_SKIP install -y --skip-unavailable code
# KeePassXC: passwords (Mod + F7)
run sudo dnf $DNF_SKIP install -y --skip-unavailable keepassxc
# OpenConnect VPN (Cisco AnyConnect & co.) through NetworkManager
run sudo dnf $DNF_SKIP install -y --skip-unavailable openconnect NetworkManager-openconnect NetworkManager-openconnect-gnome nm-connection-editor
# Midnight Commander (two panels, F-keys)
run sudo dnf $DNF_SKIP install -y --skip-unavailable mc
# zathura: PDF viewer (e h t d), the default for PDFs
run sudo dnf $DNF_SKIP install -y --skip-unavailable zathura zathura-pdf-mupdf
if ! $DRY && ! grep -qs '^application/pdf=' /etc/xdg/mimeapps.list; then
    sudo mkdir -p /etc/xdg
    grep -qs '^\[Default Applications\]' /etc/xdg/mimeapps.list \
        || printf '[Default Applications]\n' | sudo tee -a /etc/xdg/mimeapps.list >/dev/null
    sudo sed -i '/^\[Default Applications\]/a application/pdf=org.pwmt.zathura.desktop' /etc/xdg/mimeapps.list
fi
# duf (how full the disks are), gdu (what takes the space), Disks (partitions)
run sudo dnf $DNF_SKIP install -y --skip-unavailable duf gdu gnome-disk-utility
# Docker (Fedora's moby-engine), Compose and Buildx; started on first use
run sudo dnf $DNF_SKIP install -y --skip-unavailable moby-engine docker-compose docker-buildx \
    && run sudo systemctl enable --now docker.socket

# swayimg: the picture viewer (e / d previous / next, Return gallery)
run sudo dnf $DNF_SKIP install -y --skip-unavailable swayimg
put "$F/swayimg/init.lua" "$HOME/.config/swayimg/init.lua"
put "$F/swayimg/config" "$HOME/.config/swayimg/config"
$DRY || bash "$F/swayimg/set-default.sh"
# udiskie: USB sticks mount by themselves (niri starts it at login)
run sudo dnf $DNF_SKIP install -y --skip-unavailable udiskie gvfs udisks2
put "$F/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
# fastfetch keeps the logo it drew last; forget it so a changed logo shows.
$DRY || rm -rf "${XDG_CACHE_HOME:-$HOME/.cache}/fastfetch/images"
ok "fastfetch: run fastfetch (the kit's logo; ~/.config/fastfetch/config.jsonc)"
ok "prompt: Starship in fish, bash and zsh (folder, git, ⎈ Kubernetes context, time; ~/.config/starship.toml)"
ok "yazi: type y in the terminal; e h t d to move, ~ for every key (docs: yazi.md)"

# Helix: the same keys as LazyVim and Zed (command: hx)
run sudo dnf $DNF_SKIP install -y --skip-unavailable helix
put "$F/helix/config.toml" "$HOME/.config/helix/config.toml"
ok "Helix: hx; e h t d to move, k delete, Ctrl+t leaves insert (docs: helix.md)"

# Geany: light GTK IDE; Geany's Alt keys moved to Ctrl (Right Alt is your Mod)
run sudo dnf $DNF_SKIP install -y --skip-unavailable geany
put "$F/geany/keybindings.conf" "$HOME/.config/geany/keybindings.conf"
put "$F/zathura/zathurarc" "$HOME/.config/zathura/zathurarc"
put "$F/tmux/tmux.conf" "$HOME/.config/tmux/tmux.conf"
# Midnight Commander: the kit's keys always; its settings file only if there's
# none yet (mc saves your menu choices there)
put "$F/mc/mc.keymap" "$HOME/.config/mc/mc.keymap"
[[ -e "$HOME/.config/mc/ini" ]] || put "$F/mc/ini" "$HOME/.config/mc/ini"
ok "Geany: launcher 'Geany'; Ctrl keys, F5 run, F9 build (docs: geany.md)"

# Rune is no longer part of the kit: remove it wherever it was installed (the
# kit's old copy in /opt/rune, Rune's own installer in your home, an RPM or a
# Flatpak), its launcher entries, and "open with Rune" defaults. Only entries
# named exactly "Rune" count (RuneLite and friends are left alone). Its
# settings in ~/.rune stay; delete that folder if you like.
rune_ids=() rune_gone=false
for d in /usr/local/share/applications /usr/share/applications "$HOME/.local/share/applications"; do
    for f in "$d"/*.desktop; do
        [[ -f $f ]] && grep -qx 'Name=Rune' "$f" || continue
        rune_ids+=("$(basename "$f")")
        exe="$(sed -n 's/^Exec=\([^ ]*\).*/\1/p' "$f" | head -1)"
        if [[ $d == /usr/share/applications ]]; then
            pkg="$(rpm -qf --qf '%{NAME}\n' "$f" 2>/dev/null)" || pkg=""
            [[ -n $pkg ]] && run sudo dnf remove -y "$pkg"
        elif [[ $exe == */rune.app/bin/rune ]]; then
            app="${exe%/bin/rune}"
            if [[ $app == "$HOME"/* ]]; then run rm -rf "$app"; else run sudo rm -rf "$app"; fi
        fi
        if [[ $d == "$HOME"/* ]]; then run rm -f "$f"; elif [[ -e $f ]]; then run sudo rm -f "$f"; fi
        rune_gone=true
    done
done
if [[ -e /opt/rune || -e /usr/local/bin/rune ]]; then
    run sudo rm -rf /opt/rune /usr/local/bin/rune
    run sudo find /usr/local/share/icons/hicolor -name rune.png -delete
    rune_gone=true
fi
for l in "$HOME/.local/bin/rune"; do
    [[ -L $l || -f $l ]] && { run rm -f "$l"; rune_gone=true; }
done
if command -v flatpak >/dev/null; then
    while read -r fid fname; do
        [[ $fname == Rune ]] && { run flatpak uninstall -y "$fid"; rune_ids+=("$fid.desktop"); rune_gone=true; }
    done < <(flatpak list --app --columns=application,name 2>/dev/null || true)
fi
# "Open with" defaults pointing at Rune (the file manager's ✓)
for id in "${rune_ids[@]}"; do
    for m in "$HOME/.config/mimeapps.list" "$HOME/.local/share/applications/mimeapps.list"; do
        [[ -f $m ]] && grep -qF "$id" "$m" || continue
        run sed -i -e "s/${id//./\\.};\\?//g" -e '/^[^=[]*=$/d' "$m"
    done
done
command -v update-desktop-database >/dev/null && [[ -d $HOME/.local/share/applications ]] \
    && { update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true; }
$rune_gone && ok "Rune removed (Geany is the IDE now; pick a new default for text files in Open With)"

# Terra, limited to the Noctalia login screen (left as is where Terra is
# already set up, as on Ultramarine). An older kit allowed MangoWM too.
if ! grep -qs '^\[terra\]' /etc/yum.repos.d/*.repo; then
    if $DRY; then
        printf '    [dry-run] write /etc/yum.repos.d/terra.repo (only noctalia-greeter)\n'
    else
        sudo tee /etc/yum.repos.d/terra.repo >/dev/null <<'TERRA'
[terra]
name=Terra $releasever (only the Noctalia login screen; added by One-Handed Fedora Remix)
baseurl=https://repos.fyralabs.com/terra$releasever
type=rpm
skip_if_unavailable=True
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://repos.fyralabs.com/terra$releasever/key.asc
enabled=1
metadata_expire=4h
# Only the Noctalia login screen comes from Terra; everything else stays Fedora's.
includepkgs=noctalia-greeter
TERRA
    fi
elif grep -qs 'added by One-Handed Fedora Remix' /etc/yum.repos.d/terra.repo; then
    run sudo sed -i -e 's/^includepkgs=.*/includepkgs=noctalia-greeter/' \
        -e 's/^name=Terra .*/name=Terra $releasever (only the Noctalia login screen; added by One-Handed Fedora Remix)/' \
        -e 's/^# Only MangoWM and the Noctalia.*/# Only the Noctalia login screen comes from Terra; everything else stays Fedora'"'"'s./' \
        /etc/yum.repos.d/terra.repo
fi

# Mango is no longer part of the kit: remove it and its kit-written config.
if rpm -q mangowm >/dev/null 2>&1; then
    run sudo dnf $DNF_SKIP remove -y mangowm xdg-desktop-portal-wlr
    ok "Mango removed (niri is the one session; Dux or Noctalia: gnc-shell)"
fi
[[ -d "$HOME/.config/mango" ]] && run rm -rf "$HOME/.config/mango"
[[ -e /usr/share/backgrounds/onehand/cheatsheet.png ]] && run sudo rm -f /usr/share/backgrounds/onehand/cheatsheet.png

# The login screen lists every session and remembers the last one.
if [[ -f /etc/greetd/config.toml ]] && grep -q 'tuigreet' /etc/greetd/config.toml \
        && ! grep -q -- '--remember-session' /etc/greetd/config.toml; then
    run sudo sed -i 's|tuigreet --time --remember |tuigreet --time --remember --remember-session --sessions /usr/share/wayland-sessions |' /etc/greetd/config.toml
fi

# Virtual machines: KVM + libvirt + virt-manager, no password prompts for admins
run sudo dnf $DNF_SKIP install -y --skip-unavailable virt-manager virt-install virt-viewer qemu-kvm \
    libvirt-daemon-kvm libvirt-daemon-config-network edk2-ovmf swtpm
put "$F/virt/50-onehand-libvirt.rules" /etc/polkit-1/rules.d/50-onehand-libvirt.rules sudo
for s in virtqemud virtnetworkd virtstoraged virtnodedevd virtsecretd virtinterfaced virtnwfilterd; do
    run sudo systemctl enable --now "${s}.socket" 2>/dev/null || true
done
ok "virt-manager: VMs open on the workspace \"vm\" (docs: virtualization.md)"

# ------------------------------------------------------------------ 2. keyboard
step "3/10  Sticky Right Ctrl / Right Shift (keyd)"
put "$F/keyd/default.conf" /etc/keyd/default.conf sudo
# The layout itself (right-handed Dvorak + Polish); niri, the login screen and
# the console read it from here.
put "$F/xkb/dvorak_r_pl" /etc/xkb/symbols/dvorak_r_pl sudo 644
run sudo systemctl restart keyd || warn "keyd didn't restart; reboot to apply"
ok "tap Right Ctrl or Right Shift, then the key (a tap is forgotten after 1 s)"

# ------------------------------------------------------------------ 3. niri
step "4/10  niri: screens, window switcher, break reminders, dictation keys"
nd="$HOME/.config/niri"
put "$F/bin/gnc-monitors" /usr/local/bin/gnc-monitors sudo 755
put "$F/bin/gnc-second-screen" /usr/local/bin/gnc-second-screen sudo 755
put "$F/bin/gnc-keyboard-check" /usr/local/bin/gnc-keyboard-check sudo 755
put "$F/bin/gnc-terminal" /usr/local/bin/gnc-terminal sudo 755
put "$F/bin/gnc-windows" /usr/local/bin/gnc-windows sudo 755
put "$F/bin/gnc-dojo" /usr/local/bin/gnc-dojo sudo 755
put "$F/bin/gnc-dojo-solo" /usr/local/bin/gnc-dojo-solo sudo 755
put "$F/dojo/onehand-dojo.desktop" /usr/share/applications/onehand-dojo.desktop sudo
# gnc-learn: every tutorial in one menu, the same on every machine
put "$F/bin/gnc-learn" /usr/local/bin/gnc-learn sudo 755
put "$F/learn/onehand-learn.desktop" /usr/share/applications/onehand-learn.desktop sudo
# Excalidraw: excalidraw.com in its own app window
put "$F/excalidraw/excalidraw" /usr/local/bin/excalidraw sudo 755
put "$F/excalidraw/excalidraw.desktop" /usr/share/applications/excalidraw.desktop sudo
put "$F/excalidraw/excalidraw.png" /usr/share/icons/hicolor/180x180/apps/excalidraw.png sudo
put "$F/bin/gnc-obsidian" /usr/local/bin/gnc-obsidian sudo 755
for f in trainer.html cheat-sheets.pdf niri-tutorial.pdf nvim-tutor.txt helix-tutor.txt; do
    put "$F/learn/$f" "/usr/local/share/onehand/learn/$f" sudo
done
put "$F/bin/gnc-breaks" /usr/local/bin/gnc-breaks sudo 755
put "$F/bin/gnc-lock" /usr/local/bin/gnc-lock sudo 755
put "$F/bin/gnc-unpack" /usr/local/bin/gnc-unpack sudo 755
put "$F/bin/gnc-drives" /usr/local/bin/gnc-drives sudo 755
put "$F/bin/gnc-storage" /usr/local/bin/gnc-storage sudo 755
put "$F/bin/gnc-search" /usr/local/bin/gnc-search sudo 755
put "$F/bin/gnc-nvidia" /usr/local/bin/gnc-nvidia sudo 755
put "$F/bin/gnc-rust" /usr/local/bin/gnc-rust sudo 755
put "$F/bin/gnc-resolve" /usr/local/bin/gnc-resolve sudo 755
put "$F/bin/gnc-steam" /usr/local/bin/gnc-steam sudo 755
put "$F/bin/gnc-dictate" /usr/local/bin/gnc-dictate sudo 755
put "$F/bin/gnc-speech" /usr/local/bin/gnc-speech sudo 755
put "$F/bin/gnc-shell" /usr/local/bin/gnc-shell sudo 755
# Login screen: Noctalia greeter (text login if it can't start). Only switched
# when greetd is the login manager here; GDM / SDDM are left alone.
run sudo dnf $DNF_SKIP install -y --skip-unavailable noctalia-greeter
put "$F/login/gnc-greeter" /usr/local/bin/gnc-greeter sudo 755
put "$F/login/noctalia-greeter.toml" /etc/onehand/noctalia-greeter.toml sudo
if [[ -f /etc/greetd/config.toml ]] && grep -q 'tuigreet' /etc/greetd/config.toml \
   && systemctl is-enabled --quiet greetd.service 2>/dev/null; then
    if $DRY; then
        printf '    [dry-run] switch greetd to the Noctalia login screen (gnc-greeter)\n'
    elif command -v noctalia-greeter-session >/dev/null; then
        sudo bash -c '
            printf "d /var/lib/noctalia-greeter 0750 greetd greetd -\nd /var/log/noctalia-greeter 0750 greetd greetd -\n" > /etc/tmpfiles.d/noctalia-greeter.conf
            systemd-tmpfiles --create noctalia-greeter.conf
            GREETER_USER=greetd noctalia-greeter-apply-appearance --setup-system >/dev/null 2>&1 || true
            grep -qs "One-Handed Fedora Remix" /var/lib/noctalia-greeter/greeter.toml \
                || install -m 644 /etc/onehand/noctalia-greeter.toml /var/lib/noctalia-greeter/greeter.toml
            chown -R greetd:greetd /var/lib/noctalia-greeter /var/log/noctalia-greeter
            cp -a /etc/greetd/config.toml /etc/greetd/config.toml.bak.$(date +%Y%m%d-%H%M%S)
            sed -i "s|^command = \".*tuigreet.*\"|command = \"/usr/local/bin/gnc-greeter\"|" /etc/greetd/config.toml'
        ok "login screen: Noctalia (text login if it can't start; back: sudo touch /etc/onehand/text-login)"
    else
        warn "noctalia-greeter isn't installed (Terra unreachable?); keeping the text login"
    fi
fi
put "$F/niri/onehand-rules.kdl" "$nd/onehand-rules.kdl"
# File dialogs (Open / Save as) from the GTK portal: GNOME's needs Nautilus.
if ! cmp -s "$F/niri/niri-portals.conf" "$HOME/.config/xdg-desktop-portal/niri-portals.conf" 2>/dev/null; then
    put "$F/niri/niri-portals.conf" "$HOME/.config/xdg-desktop-portal/niri-portals.conf"
    $DRY || systemctl --user try-restart xdg-desktop-portal.service 2>/dev/null || true
fi
if [[ -e "$nd/onehand-monitors.kdl" ]]; then ok "keeping your onehand-monitors.kdl"
else put "$F/niri/onehand-monitors.kdl" "$nd/onehand-monitors.kdl"; fi
for f in colors layout alttab binds; do
    [[ -e "$nd/dms/$f.kdl" ]] || run install -D -m 644 /dev/null "$nd/dms/$f.kdl"
done
# Desktop shell: Dux or Noctalia, switched per user with `gnc-shell`.
# Both are installed; the active one is shell.kdl / shell.conf (a copy).
run sudo dnf $DNF_SKIP install -y --skip-unavailable noctalia
put "$F/noctalia/10-onehand.toml" /etc/xdg/noctalia/10-onehand.toml sudo
put "$F/niri/shell-dux.kdl" "$nd/shell-dux.kdl"
put "$F/niri/shell-noctalia.kdl" "$nd/shell-noctalia.kdl"
active="$(sed -n '1s|^// shell: *||p' "$nd/shell.kdl" 2>/dev/null || true)"
[[ $active == dux || $active == noctalia ]] || active=dux
# Refresh the active copy from the new version of its shell file.
put "$F/niri/shell-$active.kdl" "$nd/shell.kdl"
ok "desktop shell: $active (switch: gnc-shell dux | gnc-shell noctalia)"
# niri now starts the shell itself (shell.kdl): drop Dux's old systemd
# autostart, or Dux would start twice.
run sudo rm -f /etc/systemd/user/niri.service.wants/dms.service
run rm -f "$HOME/.config/systemd/user/niri.service.wants/dms.service"
# Dux's own service (dms run --session) can come back with a Dux update and
# then runs whichever shell you chose: Dux beside, or instead of, Noctalia
# (two clipboard managers, Noctalia's keys answered by nobody). Mask it for
# good; niri's shell.kdl is the one place a shell starts from.
run sudo systemctl --global mask dms.service
if ! $DRY && [[ $active == noctalia ]] && systemctl --user is-active -q dms.service 2>/dev/null; then
    systemctl --user stop dms.service 2>/dev/null || true
    warn "Dux was running beside Noctalia (its own service); stopped. Log out and back in once."
fi
# Your own niri additions live in local.kdl (included last by config.kdl,
# never replaced). Create it, then carry over any include line you had added
# to config.kdl yourself (e.g. work-session.kdl), so replacing config.kdl
# below doesn't drop it.
local_kdl="$nd/local.kdl"
if ! $DRY; then
    [[ -e "$local_kdl" ]] || printf '%s\n' '// Your own niri settings: keys, window rules, includes.' \
        '// gnc-update never touches this file. It is read last, so it overrides the kit.' > "$local_kdl"
    kit_includes="$(grep -E '^[[:space:]]*include[[:space:]]' "$F/niri/config.kdl" | sed 's/^[[:space:]]*//')"
    own_includes() {   # include lines of $1 that the kit's config.kdl doesn't have
        [[ -e "$1" ]] || return 0
        local l
        while IFS= read -r l; do
            l="$(sed 's/^[[:space:]]*//' <<<"$l")"
            [[ $'\n'"$kit_includes"$'\n' == *$'\n'"$l"$'\n'* ]] || printf '%s\n' "$l"
        done < <(grep -E '^[[:space:]]*include[[:space:]]' "$1" || true)
    }
    # The current config, and the newest backup (an earlier gnc-update may
    # already have dropped a line from config.kdl).
    newest_bak="$(ls -t "$nd"/config.kdl.bak.* 2>/dev/null | head -n1 || true)"
    while IFS= read -r line; do
        [[ -n "$line" ]] || continue
        file="$(sed -E 's/.*"([^"]+)".*/\1/' <<<"$line")"
        [[ $file == local.kdl ]] && continue
        [[ $file == /* ]] || file="$nd/$file"
        [[ -e "$file" ]] || continue              # don't carry over a broken include
        grep -qxF -- "$line" "$local_kdl" || { echo "$line" >> "$local_kdl"; ok "kept your $line (now in local.kdl)"; }
    done < <({ own_includes "$nd/config.kdl"; [[ -n "$newest_bak" ]] && own_includes "$newest_bak"; } | sort -u)
fi
old_cfg=""
[[ -e "$nd/config.kdl" ]] && ! cmp -s "$F/niri/config.kdl" "$nd/config.kdl" && old_cfg="$nd/config.kdl.bak.$STAMP"
put "$F/niri/config.kdl" "$nd/config.kdl"
if ! $DRY && command -v niri >/dev/null; then
    if niri validate -c "$nd/config.kdl" >/tmp/onehand-niri-validate.log 2>&1; then
        ok "niri config is valid"
    else
        warn "niri validate failed (see /tmp/onehand-niri-validate.log)"
        if [[ -n "$old_cfg" ]]; then
            cp "$old_cfg" "$nd/config.kdl"; warn "put your previous config.kdl back; the new one is in $HERE/files/niri/"
        fi
    fi
fi
# niri reloads its config by itself; place the workspaces on your screens now.
if ! $DRY && [[ -n "${NIRI_SOCKET:-}" ]]; then
    /usr/local/bin/gnc-monitors || warn "gnc-monitors failed; it runs again at next login"
fi

# ------------------------------------------------------------------ 4. terminal
step "5/10  Ghostty with fish, copy/paste without Shift"
gd="$HOME/.config/ghostty"
put "$F/ghostty/config" "$gd/config"
[[ -e "$gd/config.ghostty" ]] && warn "you also have $gd/config.ghostty; Ghostty reads both, check it doesn't override these keys"
put "$F/fish/onehand.fish" "$HOME/.config/fish/conf.d/onehand.fish"
put "$F/foot/foot.ini" "$HOME/.config/foot/foot.ini"
ok "new Ghostty windows start fish (your login shell stays as it is)"
ok "Mod + Enter opens foot instead if Ghostty can't start"
# The guides' folder was ~/Documents/OneHanded-Fedora-Remix-docs before the
# Fedora GNC name: move it once, so there's only one.
old_docs="$HOME/Documents/OneHanded-Fedora-Remix-docs"
if ! $DRY && [[ -d "$old_docs" && ! -e "$HOME/Documents/Fedora-GNC-docs" ]]; then
    mv "$old_docs" "$HOME/Documents/Fedora-GNC-docs"
fi
for f in "$F"/docs/*.md; do put "$f" "$HOME/Documents/Fedora-GNC-docs/$(basename "$f")"; done
ok "shortcut guides: ~/Documents/Fedora-GNC-docs/; tutorials: gnc-learn (launcher: One-Handed Learning)"

# ------------------------------------------------------------------ 5. dictation
step "6/10  Dictation: ydotoold virtual keyboard for Speech Note"
if $DRY; then
    printf '    [dry-run] create and start onehand-ydotoold.service; flatpak override for Speech Note\n'
else
    sudo tee /etc/systemd/system/onehand-ydotoold.service >/dev/null <<'UNIT'
[Unit]
Description=ydotoold virtual keyboard (Speech Note dictation)

[Service]
RuntimeDirectory=ydotoold
ExecStart=/usr/bin/ydotoold --socket-path=/run/ydotoold/socket --socket-perm=0666
Restart=on-failure

[Install]
WantedBy=multi-user.target
UNIT
    sudo systemctl daemon-reload
    if [[ -x /usr/bin/ydotoold ]]; then
        sudo systemctl enable --now onehand-ydotoold.service && ok "ydotoold running"
    else
        warn "ydotool isn't installed; dictation can't type into windows"
    fi
    command -v flatpak >/dev/null && sudo flatpak override --system \
        --filesystem=/run/ydotoold --env=YDOTOOL_SOCKET=/run/ydotoold/socket net.mkiol.SpeechNote || true
fi
# Speech Note answers the kit's keys only with its "Allow external
# applications to invoke actions" setting on.
$DRY || bash "$F/speechnote/allow-actions.sh" || warn "couldn't turn on Speech Note's actions setting"

# ------------------------------------------------------------------ 6. browsers
step "7/10  Browsers: Vimium C removed from the kit"
run sudo rm -f /etc/brave/policies/managed/onehand-vimium-c.json /etc/opt/chrome/policies/managed/onehand-vimium-c.json
ok "the browsers no longer install Vimium C; remove a copy already there: puzzle icon -> Vimium C -> Remove"

# ------------------------------------------------------------------ 7. name and logo
step "8/10  Fedora GNC name and logo"
put "$F/branding/onehanded-remix-logo.svg" /usr/share/icons/hicolor/scalable/apps/onehanded-remix-logo.svg sudo
put "$F/branding/onehanded-remix-logo-256.png" /usr/share/icons/hicolor/256x256/apps/onehanded-remix-logo.png sudo
put "$F/branding/onehanded-remix-logo-256.png" /usr/share/pixmaps/onehanded-remix-logo.png sudo
put "$F/branding/onehanded-remix-wordmark.svg" /usr/share/pixmaps/onehanded-remix-wordmark.svg sudo
run sudo bash "$F/branding/apply-branding.sh"
$DRY || ok "$(. /etc/os-release && echo "$PRETTY_NAME")"

# ------------------------------------------------------------------ 8. wallpaper
step "9/10  Fedora GNC wallpaper"
walls="$HOME/Pictures/Wallpapers"
for f in "$F"/wallpapers/*.png; do put "$f" "$walls/$(basename "$f")"; done
put "$F/wallpapers/onehanded-remix-2560x1440.png" /usr/share/backgrounds/onehand/default.png sudo
run sudo restorecon -R /etc/xdg/noctalia /etc/keyd /etc/brave /etc/opt/chrome /usr/local/bin /usr/share/icons/hicolor /usr/share/pixmaps /usr/share/backgrounds/onehand 2>/dev/null || true
pick="$walls/onehanded-remix-2560x1440.png"
if $DRY; then
    printf '    [dry-run] set %s as wallpaper through the active shell\n' "$pick"
elif pgrep -x noctalia >/dev/null && noctalia msg wallpaper-set "$pick" >/dev/null 2>&1; then
    ok "set as wallpaper in Noctalia (per-monitor choice: Mod + PgDn)"
elif command -v dms >/dev/null && dms ipc call wallpaper set "$pick" >/dev/null 2>&1; then
    ok "set as wallpaper (per-monitor choice, e.g. 1920x1080 on the BenQ: Mod + PgDn)"
else
    warn "couldn't set it automatically; pick it in the shell's settings (Mod + PgDn)"
fi

# ------------------------------------------------------------------ 9. snapshots
step "10/10  Snapshots before updates (Btrfs + snapper)"
run sudo dnf $DNF_SKIP install -y --skip-unavailable snapper libdnf5-plugin-actions
put "$F/bin/gnc-snapshots" /usr/local/bin/gnc-snapshots sudo 755
put "$F/snapshots/onehand-snapshots.actions" /etc/dnf/libdnf5-plugins/actions.d/onehand-snapshots.actions sudo
put "$F/snapshots/onehand-snapshots-setup.service" /etc/systemd/system/onehand-snapshots-setup.service sudo
run sudo restorecon -R /etc/dnf/libdnf5-plugins /etc/systemd/system/onehand-snapshots-setup.service 2>/dev/null || true
run sudo systemctl daemon-reload
run sudo systemctl enable onehand-snapshots-setup.service
if $DRY; then
    printf '    [dry-run] sudo gnc-snapshots setup\n'
elif sudo /usr/local/bin/gnc-snapshots setup; then
    ok "list them: gnc-snapshots list   (docs: snapshots.md)"
else
    warn "snapshots aren't set up; see: sudo gnc-snapshots setup"
fi

put "$F/keyboard/onehand-keyboard-firstboot.service" /etc/systemd/system/onehand-keyboard-firstboot.service sudo
run sudo systemctl daemon-reload
run sudo systemctl enable onehand-keyboard-firstboot.service

step "Check: right-handed Dvorak everywhere"
if $DRY; then
    printf '    [dry-run] gnc-keyboard-check\n'
else
    if ! /usr/local/bin/gnc-keyboard-check; then
        echo; echo "    Fixing it (console, login screen, X11 setting)…"
        /usr/local/bin/gnc-keyboard-check --fix || warn "not everything could be fixed; see above"
    fi
fi

# Record the kit version (gnc-version reads it).
put "$F/bin/gnc-version" /usr/local/bin/gnc-version sudo 755
put "$F/bin/gnc-update" /usr/local/bin/gnc-update sudo 755
put "$F/bin/gnc-login" /usr/local/bin/gnc-login sudo 755
# Boot screen (Plymouth): the kit's logo on dark blue. Switched once; after
# that your choice (gnc-bootscreen onehand | fedora) is kept, and the boot image
# is only rebuilt when the kit's picture changes.
bs_changed=false
cmp -s "$F/plymouth/watermark.png" /usr/share/plymouth/themes/onehand/watermark.png || bs_changed=true
put "$F/bin/gnc-bootscreen" /usr/local/bin/gnc-bootscreen sudo 755
put "$F/plymouth/onehand.plymouth" /usr/share/plymouth/themes/onehand/onehand.plymouth sudo
put "$F/plymouth/watermark.png" /usr/share/plymouth/themes/onehand/watermark.png sudo
bs_choice="$(cat /etc/onehand/bootscreen 2>/dev/null || true)"
# Also when the choice is onehand but another theme is set (a switch that
# didn't finish, or a package update that reset it).
bs_now="$(plymouth-set-default-theme 2>/dev/null || true)"
if ! $DRY && { [[ -z "$bs_choice" ]] \
               || { [[ "$bs_choice" == onehand ]] && { $bs_changed || [[ "$bs_now" != onehand ]]; }; }; }; then
    /usr/local/bin/gnc-bootscreen onehand || warn "boot screen not changed (run gnc-bootscreen onehand later)"
else
    ok "boot screen: ${bs_choice:-onehand} (switch: gnc-bootscreen onehand | fedora)"
fi
# A system upgrade (Ultramarine 44 -> 45) can switch to its own login screen
# (SDDM, Plasma Login). If the kit's was chosen, put it back.
dm_now="$(basename "$(readlink -f /etc/systemd/system/display-manager.service 2>/dev/null)" .service 2>/dev/null)"
# Two screens: the Noctalia login screen takes the keyboard on one only, so
# pin it to the main screen (once; gnc-login screen all undoes it).
if [[ $dm_now == greetd ]] && grep -qs gnc-greeter /etc/greetd/config.toml \
   && [[ -f /var/lib/noctalia-greeter/greeter.toml ]] \
   && ! sudo grep -qs 'gnc-login screen' /var/lib/noctalia-greeter/greeter.toml \
   && [[ -n ${NIRI_SOCKET:-} ]] \
   && (( $(niri msg --json outputs 2>/dev/null | jq 'length' 2>/dev/null || echo 0) > 1 )); then
    if $DRY; then printf '    [dry-run] gnc-login screen (login screen on the main screen only)\n'
    else /usr/local/bin/gnc-login screen || warn "couldn't pin the login screen to the main screen (gnc-login screen)"; fi
fi
# The work laptop's GNOME work session needs GDM (gnc-work-session): keep it,
# and record it so a later update doesn't put greetd back.
if [[ $dm_now == gdm ]] && command -v gnc-work-session >/dev/null \
   && [[ "$(cat /etc/onehand/login-choice 2>/dev/null)" != gdm ]]; then
    run sudo sh -c 'mkdir -p /etc/onehand && echo gdm > /etc/onehand/login-choice'
    ok "login screen: GDM kept (the GNOME work session needs it)"
fi
# Machines already on greetd (the ISO, an earlier setup): record that choice.
if [[ "$dm_now" == greetd && ! -e /etc/onehand/login-choice ]]; then
    run sudo sh -c 'mkdir -p /etc/onehand && echo greetd > /etc/onehand/login-choice'
fi
if [[ "$(cat /etc/onehand/login-choice 2>/dev/null)" == greetd && "$dm_now" != greetd ]] \
   && [[ -f /etc/greetd/config.toml ]] && systemctl cat greetd.service >/dev/null 2>&1; then
    if $DRY; then printf '    [dry-run] login screen: %s -> greetd (your choice)\n' "${dm_now:-none}"
    else
        [[ -n $dm_now && $dm_now != display-manager ]] && sudo systemctl disable "$dm_now.service" 2>/dev/null
        sudo systemctl enable --force greetd.service >/dev/null 2>&1 \
            && ok "login screen: back to the kit's (the system upgrade had switched to ${dm_now:-another}); from the next boot" \
            || warn "login screen: couldn't switch back to greetd (run gnc-login greetd)"
    fi
elif [[ -L /etc/systemd/system/display-manager.service ]] \
   && ! systemctl is-enabled --quiet greetd.service 2>/dev/null; then
    ok "login screen: $(basename "$(readlink -f /etc/systemd/system/display-manager.service)" .service) kept; the kit's: gnc-login greetd (docs: login.md)"
fi

# The kit's commands were renamed onehand-* -> gnc-* (2026-11-29): point the
# places that call them at the new names, then remove the old copies.
renamed="breaks dojo dojo-solo keyboard-check monitors second-screen shell snapshots terminal version welcome windows greeter"
if [[ -e /usr/local/bin/onehand-welcome ]]; then put "$F/bin/gnc-welcome" /usr/local/bin/gnc-welcome sudo 755; fi
rename_re="s#onehand-(dojo-solo|second-screen|keyboard-check|snapshots|monitors|version|welcome|windows|terminal|breaks|shell|dojo|greeter)([^a-z0-9.-]|\$)#gnc-\1\2#g"
sys_refs=(/etc/greetd/config.toml /etc/systemd/user/onehand-welcome.service
          /usr/share/applications/onehanded-welcome.desktop /usr/share/applications/onehand-dojo.desktop)
user_refs=("$HOME"/.config/autostart/*.desktop "$HOME"/.config/niri/*.kdl
           "$HOME"/.config/fish/config.fish "$HOME"/.config/fish/conf.d/*.fish)
if $DRY; then
    printf '    [dry-run] rename onehand-* commands to gnc-* in your configs; remove the old ones\n'
else
    for f in "${sys_refs[@]}"; do [[ -f $f ]] && grep -qE 'onehand-' "$f" && sudo sed -i -E "$rename_re" "$f"; done
    for f in "${user_refs[@]}"; do [[ -f $f ]] && grep -qE 'onehand-' "$f" && sed -i -E "$rename_re" "$f"; done
    for c in $renamed; do [[ -e /usr/local/bin/onehand-$c ]] && sudo rm -f "/usr/local/bin/onehand-$c"; done
    sudo systemctl daemon-reload 2>/dev/null || true
    ok "commands are now gnc-* (gnc-shell, gnc-version, gnc-monitors, …)"
fi
if $DRY; then
    printf '    [dry-run] record kit version %s in /etc/onehand/version\n' "${NEW_VERSION:-unknown}"
else
    { cat "$HERE/VERSION" 2>/dev/null || echo VERSION=unknown
      echo "SOURCE=update"
      echo "INSTALLED=$(date '+%Y-%m-%d %H:%M')"
      [[ -n "${ONEHAND_REPO_DIR:-}" ]] && echo "REPO=$ONEHAND_REPO_DIR"
    } | sudo install -D -m 644 /dev/stdin /etc/onehand/version
    ok "kit version ${NEW_VERSION:-unknown} recorded (check for newer: gnc-version)"
fi

cat <<'DONE'

    Done. Log out and back in (or reboot) once, so the monitors, Speech Note
    in the tray and fish in Ghostty all start fresh.

    One thing to do by hand, once:
      Speech Note: open it, download a Polish speech model (and a voice).
    Vimium C is no longer part of the kit: if it's still in Brave, Brave
    Nightly or Chrome, remove it there (puzzle icon -> Vimium C -> Remove).
DONE
