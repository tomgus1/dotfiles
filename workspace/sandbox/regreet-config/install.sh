#!/bin/sh
# Install ReGreet as the greetd greeter. Run with: sudo sh install.sh
set -eu
cd "$(dirname "$0")"
for f in fw13-wallpaper-7.jpg fw13-wallpaper-7-blur.jpg; do
  [ -f "$f" ] || { echo "Missing $f - run ./make-wallpapers.sh as your user first."; exit 1; }
done
[ -x ../ReGreet/target/release/regreet ] || { echo "ReGreet not built - run ./build-regreet.sh as your user first."; exit 1; }
dnf install -y cage wlr-randr rsms-inter-vf-fonts
install -m755 ../ReGreet/target/release/regreet /usr/local/bin/regreet
install -m755 regreet-session /usr/local/bin/regreet-session
install -Dm644 fw13-wallpaper-7.jpg /usr/share/backgrounds/greetd/fw13-wallpaper-7.jpg
install -Dm644 fw13-wallpaper-7-blur.jpg /usr/share/backgrounds/greetd/fw13-wallpaper-7-blur.jpg
[ -e /etc/greetd/config.toml.bak ] || cp /etc/greetd/config.toml /etc/greetd/config.toml.bak
install -m644 config.toml regreet.toml regreet.css /etc/greetd/
install -m644 pam-greetd /etc/pam.d/greetd
install -m644 regreet-tmpfiles.conf /etc/tmpfiles.d/regreet.conf
semanage fcontext -a -t xdm_var_lib_t '/var/lib/regreet(/.*)?' 2>/dev/null || true
systemd-tmpfiles --create /etc/tmpfiles.d/regreet.conf
restorecon -Rv /usr/local/bin/regreet /usr/local/bin/regreet-session /var/lib/regreet /usr/share/backgrounds/greetd
# leftover from niri: binary is gone, entry would fail
rm -f /usr/share/xsessions/niri.desktop
systemctl disable sddm
systemctl enable greetd
echo "Done. Reboot to use ReGreet. Recovery: Ctrl+Alt+F3, log in, then:"
echo "  sudo systemctl disable greetd && sudo systemctl enable sddm && sudo reboot"
