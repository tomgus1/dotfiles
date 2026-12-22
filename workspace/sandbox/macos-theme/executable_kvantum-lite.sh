#!/bin/sh
# Build "MacTahoeDarkLite": MacTahoe Dark Kvantum theme with the glass toned down.
# Re-run after updating/reinstalling MacTahoe-kde.
set -e
SRC="$HOME/.config/Kvantum/MacTahoe"
DST="$HOME/.config/Kvantum/MacTahoeDarkLite"
mkdir -p "$DST"
cp "$SRC/MacTahoeDark.svg" "$DST/MacTahoeDarkLite.svg"
sed \
  -e 's/^left_tabs=.*/left_tabs=true/' \
  -e 's/^translucent_windows=.*/translucent_windows=false/' \
  -e 's/^reduce_window_opacity=.*/reduce_window_opacity=0/' \
  -e 's/^reduce_menu_opacity=.*/reduce_menu_opacity=10/' \
  -e 's/^menu_blur_radius=.*/menu_blur_radius=4/' \
  -e 's/^tooltip_blur_radius=.*/tooltip_blur_radius=4/' \
  "$SRC/MacTahoeDark.kvconfig" > "$DST/MacTahoeDarkLite.kvconfig"
kwriteconfig6 --file Kvantum/kvantum.kvconfig --group General --key theme MacTahoeDarkLite
echo "Kvantum theme set to MacTahoeDarkLite"
