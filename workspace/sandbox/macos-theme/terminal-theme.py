#!/usr/bin/env python3
"""Apply a Catppuccin Mocha-on-grey terminal palette to Konsole, Kwi, foot and Alacritty.

Background/foreground/selection come from the MacTahoe Dark KDE colour scheme;
the 16 ANSI colours are Apple's dark-mode system colours.
Fonts and transparency are left as they are in each terminal.
Re-run any time; edit PALETTE to tweak.
"""
import os
import re

HOME = os.path.expanduser("~")

PALETTE = {
    # Catppuccin Mocha colours on MacTahoe grey (background replaces Mocha's navy)
    "bg": "242424", "fg": "cdd6f4",
    "cursor": "f5e0dc", "cursor_text": "242424",
    "sel_bg": "45475a", "sel_fg": "cdd6f4",
    "normal": ["45475a", "f38ba8", "a6e3a1", "f9e2af", "89b4fa", "f5c2e7", "94e2d5", "bac2de"],
    "bright": ["585b70", "f38ba8", "a6e3a1", "f9e2af", "89b4fa", "f5c2e7", "94e2d5", "a6adc8"],
}

def rgb(h):
    return ",".join(str(int(h[i:i + 2], 16)) for i in (0, 2, 4))

# ---------- Konsole / Kwi (.colorscheme) ----------
def konsole_scheme(name):
    p = PALETTE
    out = []
    def block(sec, col):
        for suffix in ("", "Faint", "Intense"):
            out.append(f"[{sec}{suffix}]\nColor={rgb(col)}\n")
    block("Background", p["bg"])
    block("Foreground", p["fg"])
    for i in range(8):
        out.append(f"[Color{i}]\nColor={rgb(p['normal'][i])}\n")
        out.append(f"[Color{i}Faint]\nColor={rgb(p['normal'][i])}\n")
        out.append(f"[Color{i}Intense]\nColor={rgb(p['bright'][i])}\n")
    out.append(f"[General]\nDescription={name}\nOpacity=1\nWallpaper=\n")
    return "\n".join(out)

def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write(text)
    print("wrote", path)

def set_ini(path, section, key, value):
    with open(path) as f:
        s = f.read()
    pat = re.compile(rf"(\[{re.escape(section)}\][^\[]*?^){re.escape(key)}=.*?$", re.M | re.S)
    if pat.search(s):
        s = pat.sub(rf"\g<1>{key}={value}", s, count=1)
    elif f"[{section}]" in s:
        s = s.replace(f"[{section}]", f"[{section}]\n{key}={value}", 1)
    else:
        s += f"\n[{section}]\n{key}={value}\n"
    with open(path, "w") as f:
        f.write(s)
    print(f"set {path} [{section}] {key}={value}")

scheme = konsole_scheme("Catppuccin Mocha (grey)")

# Konsole
write(f"{HOME}/.local/share/konsole/MacTahoe-Dark.colorscheme", scheme)
set_ini(f"{HOME}/.local/share/konsole/zsh.profile", "Appearance", "ColorScheme", "MacTahoe-Dark")

# Kwi (Flatpak) — keeps the previous user scheme file, just switches to the new one
kwi_dir = f"{HOME}/.var/app/org.kde.kwi/data/kwi/color-schemes/user"
write(f"{kwi_dir}/mactahoe-dark.colorscheme", scheme)
set_ini(f"{HOME}/.var/app/org.kde.kwi/config/kwiterminalrc", "Appearance", "ColorScheme", "user:mactahoe-dark.colorscheme")

# ---------- foot ----------
foot = f"{HOME}/.config/foot/foot.ini"
with open(foot) as f:
    s = f.read()
p = PALETTE
m = re.search(r"^\[colors-dark\]\n(.*?)(?=^#+\n# Key bindings|^\[(?!colors-dark))", s, re.M | re.S)
old = m.group(1)
keep = [l for l in old.splitlines() if l.startswith(("alpha=", "blur="))]  # keep transparency
new = [f"cursor={p['cursor_text']} {p['cursor']}", f"foreground={p['fg']}", f"background={p['bg']}", *keep]
new += [f"regular{i}={c}" for i, c in enumerate(p["normal"])]
new += [f"bright{i}={c}" for i, c in enumerate(p["bright"])]
new += [f"selection-foreground={p['sel_fg']}", f"selection-background={p['sel_bg']}",
        f"search-box-no-match={p['bg']} {p['normal'][1]}", f"search-box-match={p['fg']} 3a3a3c",
        f"jump-labels={p['bg']} {p['normal'][3]}", f"urls={p['bright'][4]}"]
s = s[:m.start(1)] + "# MacTahoe Dark (terminal-theme.py)\n" + "\n".join(new) + "\n\n" + s[m.end(1):]
write(foot, s)

# ---------- Alacritty ----------
ala = f"{HOME}/.config/alacritty/alacritty.toml"
with open(ala) as f:
    s = f.read()
names = ["black", "red", "green", "yellow", "blue", "magenta", "cyan", "white"]
colors = f'''# MacTahoe Dark (terminal-theme.py)
[colors.primary]
background = "#{p['bg']}"
foreground = "#{p['fg']}"

[colors.cursor]
text   = "#{p['cursor_text']}"
cursor = "#{p['cursor']}"

[colors.vi_mode_cursor]
text   = "#{p['cursor_text']}"
cursor = "#{p['bright'][4]}"

[colors.selection]
text       = "#{p['sel_fg']}"
background = "#{p['sel_bg']}"

[colors.search.matches]
foreground = "#{p['bg']}"
background = "#{p['normal'][3]}"

[colors.search.focused_match]
foreground = "#{p['bg']}"
background = "#{p['normal'][2]}"

[colors.footer_bar]
foreground = "#{p['fg']}"
background = "#3a3a3c"

[colors.normal]
''' + "\n".join(f'{n:<7} = "#{c}"' for n, c in zip(names, p["normal"])) + '''

[colors.bright]
''' + "\n".join(f'{n:<7} = "#{c}"' for n, c in zip(names, p["bright"])) + "\n\n"
# replace everything from [colors.primary] up to (not including) the bare [colors] table
m = re.search(r"^(# MacTahoe Dark \(terminal-theme\.py\)\n)?\[colors\.primary\].*?(?=^\[colors\]\s*$)", s, re.M | re.S)
s = s[:m.start()] + colors + s[m.end():]
write(ala, s)

# ======================================================================
# Look & feel: frosted transparency and padding (scrollbar and tab bar left visible — user preference)
# ======================================================================
OPACITY = 0.90   # 1.0 = solid; blur is always on so it reads as frosted glass
PADDING = 14     # px around the text

# Konsole: opacity/blur live in the colour scheme; layout in the profile
ks = f"{HOME}/.local/share/konsole/MacTahoe-Dark.colorscheme"
set_ini(ks, "General", "Opacity", str(OPACITY))
set_ini(ks, "General", "Blur", "true")
prof = f"{HOME}/.local/share/konsole/zsh.profile"
set_ini(prof, "General", "TerminalMargin", str(PADDING))
set_ini(prof, "General", "TerminalCenter", "true")

# Kwi
kc = f"{HOME}/.var/app/org.kde.kwi/config/kwiterminalrc"
set_ini(kc, "Appearance", "BackgroundOpacity", str(OPACITY))
set_ini(kc, "Appearance", "BackgroundBlur", "true")

# foot
with open(foot) as f:
    s = f.read()
s = re.sub(r"^alpha=.*$", f"alpha={OPACITY}", s, flags=re.M)
if not re.search(r"^blur=", s, re.M):
    s = s.replace(f"alpha={OPACITY}", f"alpha={OPACITY}\nblur=yes", 1)
s = re.sub(r"^pad=.*$", f"pad={PADDING}x{PADDING} center", s, flags=re.M)
write(foot, s)

# Alacritty
with open(ala) as f:
    s = f.read()
s = re.sub(r"^opacity\s*=.*$", f"opacity = {OPACITY}         # frosted: blur below", s, flags=re.M)
if not re.search(r"^blur\s*=", s, re.M):
    s = re.sub(r"^(opacity\s*=.*)$", r"\1\nblur = true", s, count=1, flags=re.M)
s = re.sub(r"^padding\s*=.*$", f"padding = {{ x = {PADDING}, y = {PADDING} }}", s, flags=re.M)
write(ala, s)
