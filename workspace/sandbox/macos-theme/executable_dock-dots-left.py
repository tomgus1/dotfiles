#!/usr/bin/env python3
"""Put the dock's running-app dots on the left of each icon (for a dock on the
right screen edge), like macOS.

Plasma's task manager on a right-edge panel looks for "east-" versions of the
task graphics first and falls back to the plain ones (dot underneath). MacTahoe
ships no "east-" versions, so this adds them: every normal/focus/hover/
minimized/attention/progress piece, rotated a quarter turn so the bottom strip
(with the dot) becomes the left strip. Original elements are left untouched.

Re-run after reinstalling/updating MacTahoe-kde. Usage:
    dock-dots-left.py [--force] [path/to/tasks.svgz]
--force rebuilds from the saved original (after changing DOT_SHIFT/DOT_MARGIN).
"""
import copy
import gzip
import os
import re
import shutil
import sys
import xml.etree.ElementTree as ET

SVG = "http://www.w3.org/2000/svg"
ET.register_namespace("", SVG)
for p, uri in {"inkscape": "http://www.inkscape.org/namespaces/inkscape",
               "sodipodi": "http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd",
               "xlink": "http://www.w3.org/1999/xlink"}.items():
    ET.register_namespace(p, uri)

args = [a for a in sys.argv[1:] if a != "--force"]
force = "--force" in sys.argv
path = args[0] if args else os.path.expanduser(
    "~/.local/share/plasma/desktoptheme/MacTahoe-Dark/widgets/tasks.svgz")

# Spacing between the dot and the icon (theme units ~ logical px):
DOT_SHIFT = 3    # move the dot this far outwards, away from the icon
DOT_MARGIN = 9   # icon inset on the dot side (MacTahoe uses 4 underneath)

# Quarter turn clockwise: what was on the bottom ends up on the left, etc.
ROT = {"bottom": "left", "left": "top", "top": "right", "right": "bottom", "center": "center"}
STATES = "normal|focus|hover|minimized|attention|progress"

if force and os.path.exists(path + ".orig"):
    shutil.copy2(path + ".orig", path)
raw = gzip.open(path).read()
root = ET.fromstring(raw)
if any(e.get("id", "").startswith("east-") for e in root.iter()):
    print("east- elements already present; nothing to do.")
    sys.exit(0)

def numbers(s):
    return [float(v) for v in re.findall(r"-?\d+(?:\.\d+)?(?:e-?\d+)?", s or "")]

def group_bounds(g):
    """Bounds of a state piece: the first child rect, mapped through the
    rect's own transform and the group's translate/matrix."""
    r = next(c for c in g if c.tag == f"{{{SVG}}}rect")
    x, y, w, h = (float(r.get(k)) for k in ("x", "y", "width", "height"))
    if r.get("transform", "").startswith("scale(-1)"):
        x, y = -x - w, -y - h
    a, b, c, d, e, f = 1, 0, 0, 1, 0, 0
    t = g.get("transform", "")
    if t.startswith("translate"):
        e, f = (numbers(t) + [0])[:2]
    elif t.startswith("matrix"):
        a, b, c, d, e, f = numbers(t)
    return a * x + e, d * y + f, a * w, d * h

added = 0
for el in list(root.iter()):
    eid = el.get("id", "")
    m = re.fullmatch(rf"({STATES})-(center|top|bottom|left|right)", eid)
    h = re.fullmatch(rf"({STATES})-hint-(top|bottom|left|right)-margin", eid)
    if m:
        x, y, w, hh = group_bounds(el)
        new_id = f"east-{m.group(1)}-{ROT[m.group(2)]}"
    elif h:
        x, y, w, hh = (float(el.get(k)) for k in ("x", "y", "width", "height"))
        new_id = f"east-{h.group(1)}-hint-{ROT[h.group(2)]}-margin"
    else:
        continue
    if new_id.endswith("-hint-left-margin"):
        # Wider inset on the dot side so the icon sits clear of the dot
        ET.SubElement(root, f"{{{SVG}}}rect", {"id": new_id, "x": f"{x:.4f}", "y": f"{y:.4f}",
                                               "width": str(DOT_MARGIN), "height": "0.1",
                                               "style": "fill:none"})
        added += 1
        continue
    cx, cy = x + w / 2, y + hh / 2
    piece = copy.deepcopy(el)
    for sub in piece.iter():
        sub.attrib.pop("id", None)
    if m and m.group(2) == "bottom":
        # The dot (and progress bar) are the small rects in the bottom strip; pushing
        # them down here moves them outwards once the strip is rotated to the left.
        for r in piece.iter(f"{{{SVG}}}rect"):
            if r.get("height") == "4":
                r.set("y", f"{float(r.get('y')) + DOT_SHIFT:g}")
    wrapper = ET.SubElement(root, f"{{{SVG}}}g",
                            {"id": new_id, "transform": f"rotate(90,{cx:.4f},{cy:.4f})"})
    wrapper.append(piece)
    added += 1

if not os.path.exists(path + ".orig"):
    shutil.copy2(path, path + ".orig")
with gzip.open(path, "wb") as out:
    out.write(ET.tostring(root, xml_declaration=True, encoding="utf-8"))
print(f"Added {added} east- elements to {path} (original saved as {os.path.basename(path)}.orig)")
