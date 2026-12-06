#!/bin/bash
# Turn on Speech Note's "Allow external applications to invoke actions"
# (Settings -> Accessibility): without it the kit's keys (Mod + c / i / a / x)
# only get "Action invocation is not enabled in settings". Keeps every other
# setting. Run as the user (not root).
set -euo pipefail
f="$HOME/.var/app/net.mkiol.SpeechNote/config/net.mkiol/dsnote/settings.conf"
mkdir -p "$(dirname "$f")"
if grep -qs '^actions_api_enabled=true' "$f"; then
    exit 0
elif grep -qs '^actions_api_enabled=' "$f"; then
    sed -i 's/^actions_api_enabled=.*/actions_api_enabled=true/' "$f"
elif grep -qs '^\[General\]' "$f"; then
    sed -i '/^\[General\]/a actions_api_enabled=true' "$f"
else
    { printf '[General]\nactions_api_enabled=true\n\n'; cat "$f" 2>/dev/null || true; } > "$f.new"
    mv "$f.new" "$f"
fi
echo "Speech Note: keyboard shortcuts allowed (Mod + c / i / a / x)"
