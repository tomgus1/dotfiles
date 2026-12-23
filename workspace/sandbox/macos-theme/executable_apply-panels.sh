#!/bin/bash
# Rebuild the macOS-style top bar + dock on this machine.
#   ./apply-panels.sh [clock-font-size] [--yes]
# clock-font-size: 6 matches the menu text on the laptop (1.5x scale, 120 DPI fonts).
# On a 1x screen try 8-9; re-run with a different value to adjust.
# WARNING: removes ALL existing panels first. Never run automatically.
set -euo pipefail
cd "$(dirname "$0")"

SIZE="${1:-6}"
[ "${2:-}" = "--yes" ] || [ "${1:-}" = "--yes" ] && YES=1 || YES=0
[ "$SIZE" = "--yes" ] && SIZE=6

if [ "$YES" != 1 ]; then
    read -r -p "This removes all current Plasma panels and rebuilds the top bar + dock. Continue? [y/N] " a
    [[ "$a" =~ ^[Yy]$ ]] || { echo "Cancelled."; exit 0; }
fi

# Fedora calls it qdbus-qt6, Arch and openSUSE qdbus6
QDBUS=$(command -v qdbus-qt6 || command -v qdbus6 || command -v qdbus) \
    || { echo "qdbus for Qt 6 not found (Fedora: qt6-qttools, Arch: qt6-tools, openSUSE: qt6-tools-qdbus)."; exit 1; }

# Menu icon: this distro's logo if its icon is installed, otherwise the KDE one
LOGO=$(. /etc/os-release && echo "${LOGO:-}")
if [ -z "$LOGO" ] || [ -z "$(find -L /usr/share/icons /usr/share/pixmaps -name "$LOGO.*" -print -quit 2>/dev/null)" ]; then
    LOGO=start-here-kde
fi
RC="$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"

out=$("$QDBUS" org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript \
      "var CLOCK_FONT_SIZE = $SIZE, QDBUS = '$(basename "$QDBUS")', LOGO = '$LOGO';
$(cat plasma-panels.js)")
TRAY=$(grep -oE 'TRAY_ID=[0-9]+' <<<"$out" | cut -d= -f2)
[ -n "$TRAY" ] || { echo "Panel script failed: $out"; exit 1; }
echo "Panels built (tray applet $TRAY). Applying tray settings..."

# Let Plasma write the new layout (and create the tray's own items) to disk
sleep 4
TOP=$(grep -oE "^\[Containments\]\[[0-9]+\]\[Applets\]\[$TRAY\]$" "$RC" | grep -oE '^\[Containments\]\[[0-9]+\]' | grep -oE '[0-9]+')
BATT=$(awk -v p="[Containments][$TOP][Applets][$TRAY][Applets][" '
    index($0, p) == 1 && /\]$/ { sec = $0 }
    /^plugin=org.kde.plasma.battery$/ && sec != "" { gsub(/.*\]\[Applets\]\[|\]$/, "", sec); print sec; exit }' "$RC")

# The tray's options can only be written while plasmashell is stopped
systemctl --user stop plasma-plasmashell
w() { kwriteconfig6 --file plasma-org.kde.plasma.desktop-appletsrc --group Containments --group "$TOP" --group Applets --group "$TRAY" "$@"; }
# Mac-style tray: network, volume, battery always; the rest behind the arrow
w --group General --key shownItems "org.kde.plasma.networkmanagement,org.kde.plasma.volume,org.kde.plasma.battery"
w --group General --key hiddenItems "org.kde.kdeconnect,org.kde.plasma.clipboard,org.kde.plasma.bluetooth,org.kde.plasma.brightness,org.kde.plasma.mediacontroller,org.kde.plasma.keyboardlayout,org.kde.plasma.manage-inputmethod,org.kde.plasma.dwellclicker"
w --group General --key iconSpacing 2
w --group General --key scaleIconsToFit false
# Battery percentage on the icon (laptops only; skipped if there's no battery item)
[ -n "$BATT" ] && w --group Applets --group "$BATT" --group Configuration --group General --key showPercentage true
systemctl --user start plasma-plasmashell

echo "Done. Clock font size: $SIZE (re-run with another value if it looks too big or small)."
