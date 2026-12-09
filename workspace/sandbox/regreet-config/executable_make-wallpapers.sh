#!/bin/sh
# Build the login wallpapers from the Framework wallpaper pack (not stored in the
# public dotfiles repo). Run as your user, before `sudo sh install.sh`.
#   fw13-wallpaper-7.jpg       the gear, as a JPEG
#   fw13-wallpaper-7-blur.jpg  blurred + dimmed copy used behind the Mac-style login
set -eu
cd "$(dirname "$0")"
SRC="${1:-$HOME/Pictures/framework-laptop13pro-wallpaper-pack/FW 13 Pro Wallpaper 7.png}"
[ -f "$SRC" ] || { echo "Wallpaper not found: $SRC (pass its path as the first argument)"; exit 1; }

python3 -I - "$SRC" <<'EOF'
import sys
from PIL import Image, ImageFilter, ImageEnhance
im = Image.open(sys.argv[1]).convert("RGB")
im.save("fw13-wallpaper-7.jpg", quality=90)
blur = im.filter(ImageFilter.GaussianBlur(max(im.size) // 60))
ImageEnhance.Brightness(blur).enhance(0.8).save("fw13-wallpaper-7-blur.jpg", quality=90)
print("wrote fw13-wallpaper-7.jpg and fw13-wallpaper-7-blur.jpg")
EOF
