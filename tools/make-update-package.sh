#!/bin/bash
# Builds the update package for machines that are already set up
# (dist/onehand-update.tar.gz) from the same files the ISO and
# fedora-setup.sh use, so the three never drift apart.
#
#   tools/make-update-package.sh [PRODUCT_NAME]     default: "One-Handed Fedora Remix"
set -euo pipefail
ROOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"
PRODUCT="${1:-Fedora GNC}"
NAME=onehand-update
OUT="$ROOT/dist"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
P="$STAGE/$NAME"; F="$P/files"
mkdir -p "$F/wallpapers" "$F/docs"

cp "$ROOT/update/update.sh" "$ROOT/update/README.txt" "$P/"
# The kit version this package installs (gnc-version reads it back).
bash "$ROOT/files/bin/gnc-version" --of "$ROOT" | grep -v "^REPO=" > "$P/VERSION"
chmod 755 "$P/update.sh"
for d in keyd niri ghostty fish foot bin branding jetbrains virt snapshots lfk yazi helix geany keyboard dojo noctalia login starship fastfetch learn plymouth zathura mc rodeo termide speechnote luciole swayimg xkb tmux passenger excalidraw lorien; do
    cp -r "$ROOT/files/$d" "$F/"
done
cp "$ROOT"/files/wallpapers/onehanded-remix-*.png "$ROOT"/files/wallpapers/niri-helix-cheatsheet-1920x1080.png "$F/wallpapers/"
cp "$ROOT"/docs/*.md "$ROOT/DIFFERENCES.md" "$F/docs/"

# The name and logo step: the ISO's branding.ks %post, minus the installer profile.
sed -n '/^%post/,/^%end/p' "$ROOT/branding.ks" | sed '1d;$d' \
    | sed -e "s|@PRODUCT@|${PRODUCT}|g" -e "s|@VARIANT@|${VARIANT:-One-Handed}|g" \
    | awk '/^cat > \/etc\/anaconda\/profile.d/{exit} {print}' \
    | sed 's|mkdir -p /usr/libexec/onehand /etc/anaconda/profile.d|mkdir -p /usr/libexec/onehand|' \
    > "$STAGE/branding.body"
{ echo '#!/bin/bash'; echo "# Gives this system the ${PRODUCT} name and logo (same as the ISO)."; cat "$STAGE/branding.body"; } \
    > "$F/branding/apply-branding.sh"
bash -n "$F/branding/apply-branding.sh"
bash -n "$P/update.sh"
# Every file update.sh copies from the package must be in it (a folder left
# out of the list above fails here, not on someone's machine).
missing=""
while read -r rel; do
    [[ -e "$F/$rel" ]] || missing+=" files/$rel"
done < <(grep -oE '"\$F/[A-Za-z0-9._/-]+"' "$P/update.sh" | tr -d '"' | sed 's|^\$F/||' | sort -u)
[[ -z "$missing" ]] || { echo "update.sh uses files the package doesn't have:$missing" >&2; exit 1; }

mkdir -p "$OUT"
tar -C "$STAGE" --owner=0 --group=0 -czf "$OUT/$NAME.tar.gz" "$NAME"
echo "Built $OUT/$NAME.tar.gz ($(du -h "$OUT/$NAME.tar.gz" | cut -f1))"
