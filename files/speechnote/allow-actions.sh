#!/bin/bash
# Turn on Speech Note's "Allow external applications to invoke actions"
# (Settings -> Accessibility): without it the kit's keys (Mod + c / i / a / x)
# only get "Action invocation is not enabled in settings". Keeps every other
# setting. Run as the user (not root).
# Also "Use system tray" + "Start in tray": closing its window then keeps it
# running in the tray, ready for the keys, instead of quitting.
set -euo pipefail
f="$HOME/.var/app/net.mkiol.SpeechNote/config/net.mkiol/dsnote/settings.conf"
mkdir -p "$(dirname "$f")"
set_true() {   # key=true in [General], keeping everything else
    local k="$1"
    if grep -qs "^$k=true" "$f"; then
        return 0
    elif grep -qs "^$k=" "$f"; then
        sed -i "s/^$k=.*/$k=true/" "$f"
    elif grep -qs '^\[General\]' "$f"; then
        sed -i "/^\[General\]/a $k=true" "$f"
    else
        { printf '[General]\n%s=true\n\n' "$k"; cat "$f" 2>/dev/null || true; } > "$f.new"
        mv "$f.new" "$f"
    fi
}
for k in actions_api_enabled use_tray start_in_tray; do set_true "$k"; done
echo "Speech Note: keyboard shortcuts allowed, stays in the tray (Mod + c / i / a / x)"
