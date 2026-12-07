#!/bin/bash
# put-config.sh: the kit's Luciole settings for the user running it, and
# Luciole as the app that opens folders. Run as the user (setup, gnc-update).
#   put-config.sh KIT_CONFIG.toml
set -uo pipefail
src="${1:?config.toml}"
dir="${XDG_CONFIG_HOME:-$HOME/.config}/luciole"
mkdir -p "$dir"
install -m 644 "$src" "$dir/config.toml"
# A key name Luciole doesn't know invalidates the whole file: if this
# version refuses the kit's keys, keep the rest and say so.
if command -v luciole >/dev/null && ! luciole config validate "$dir/config.toml" >/dev/null 2>&1; then
    sed -i '/^\[browser\.keybinds\]/,$d' "$dir/config.toml"
    echo "Luciole: this version didn't accept the kit's e h t d keys; using its own (F1 lists them)" >&2
fi
# Folders open in Luciole (a choice of your own other than Thunar stays).
desk="$(ls /usr/share/applications/ 2>/dev/null | grep -i '^[^ ]*luciole[^ ]*\.desktop$' | grep -vi chooser | head -n1)"
if [[ -n $desk ]] && command -v xdg-mime >/dev/null; then
    cur="$(xdg-mime query default inode/directory 2>/dev/null)"
    [[ -z $cur || $cur == *[Tt]hunar* || $cur == "$desk" ]] && xdg-mime default "$desk" inode/directory
fi
exit 0
