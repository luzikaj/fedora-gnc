#!/bin/bash
# install-plugins.sh: yazi's plugins for the kit, or their updates.
#   install-plugins.sh [YAZI_CONFIG_DIR]      (default ~/.config/yazi)
# split-tabs: two folders side by side, like Midnight Commander
# (F3 on / off, F12 other side, F5 copy, F6 move there; docs/yazi.md).
set -uo pipefail
dir="${1:-${XDG_CONFIG_HOME:-$HOME/.config}/yazi}/plugins"
command -v git >/dev/null || { echo "yazi plugins: git is missing" >&2; exit 1; }
mkdir -p "$dir"
get() {   # get NAME REPO_URL
    local d="$dir/$1.yazi"
    if [[ -d $d/.git ]]; then
        git -C "$d" pull -q --ff-only 2>/dev/null || echo "yazi plugins: couldn't update $1 (kept as it is)" >&2
    else
        rm -rf "$d"
        git clone -q --depth 1 "$2" "$d" || { echo "yazi plugins: couldn't download $1" >&2; return 1; }
    fi
}
get split-tabs https://github.com/terrakok/split-tabs.yazi
