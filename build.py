#!/usr/bin/env python3
"""Builds RipCord.amxd (Max for Live audio effect) from ripcord.genexpr.
Run:  python3 build.py   -> writes RipCord.amxd and RipCord.maxpat next to this file."""
import json, struct, os

HERE = os.path.dirname(os.path.abspath(__file__))
CODE = open(os.path.join(HERE, "ripcord.genexpr")).read()

ORANGE = [1.0, 0.45, 0.12, 1.0]
CREAM = [0.95, 0.91, 0.82, 1.0]
DARK = [0.13, 0.12, 0.11, 1.0]
MID = [0.45, 0.42, 0.38, 1.0]

boxes, lines = [], []

def box(id, maxclass, rect, ninl, nout, outtypes=None, pres=None, **kw):
    b = {"id": id, "maxclass": maxclass, "patching_rect": [float(v) for v in rect],
         "numinlets": ninl, "numoutlets": nout}
    if nout:
        b["outlettype"] = outtypes or [""] * nout
    if pres:
        b["presentation"] = 1
        b["presentation_rect"] = [float(v) for v in pres]
    b.update(kw)
    boxes.append({"box": b})
    return id

def obj(id, text, rect, ninl, nout, outtypes=None):
    return box(id, "newobj", rect, ninl, nout, outtypes, text=text)

def wire(src, so, dst, di):
    lines.append({"patchline": {"source": [src, so], "destination": [dst, di]}})

def param(longname, short, ptype, mmin=0.0, mmax=1.0, init=0.0, unit=0, enum=None):
    v = {"parameter_longname": longname, "parameter_shortname": short,
         "parameter_type": ptype, "parameter_mmin": float(mmin), "parameter_mmax": float(mmax),
         "parameter_initial_enable": 1, "parameter_initial": [init],
         "parameter_unitstyle": unit}
    if enum:
        v["parameter_enum"] = enum
    return {"valueof": v}

# ---------------- gen~ (embedded) ----------------
gen_patcher = {
    "fileversion": 1,
    "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1},
    "classnamespace": "dsp.gen",
    "rect": [100.0, 100.0, 700.0, 640.0],
    "boxes": [
        {"box": {"id": "g-in1", "maxclass": "newobj", "text": "in 1", "numinlets": 0, "numoutlets": 1,
                 "outlettype": [""], "patching_rect": [20.0, 20.0, 30.0, 22.0]}},
        {"box": {"id": "g-in2", "maxclass": "newobj", "text": "in 2", "numinlets": 0, "numoutlets": 1,
                 "outlettype": [""], "patching_rect": [600.0, 20.0, 30.0, 22.0]}},
        {"box": {"id": "g-code", "maxclass": "codebox", "code": CODE, "fontface": 0,
                 "fontname": "<Monospaced>", "fontsize": 12.0, "numinlets": 2, "numoutlets": 2,
                 "outlettype": ["", ""], "patching_rect": [20.0, 60.0, 610.0, 500.0]}},
        {"box": {"id": "g-out1", "maxclass": "newobj", "text": "out 1", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [20.0, 580.0, 37.0, 22.0]}},
        {"box": {"id": "g-out2", "maxclass": "newobj", "text": "out 2", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [593.0, 580.0, 37.0, 22.0]}},
    ],
    "lines": [
        {"patchline": {"source": ["g-in1", 0], "destination": ["g-code", 0]}},
        {"patchline": {"source": ["g-in2", 0], "destination": ["g-code", 1]}},
        {"patchline": {"source": ["g-code", 0], "destination": ["g-out1", 0]}},
        {"patchline": {"source": ["g-code", 1], "destination": ["g-out2", 0]}},
    ],
}

# ---------------- background / branding (presentation) ----------------
W = 392
box("bg", "panel", [700, 20, 60, 30], 1, 0, pres=[0, 0, W, 169],
    bgcolor=DARK, mode=0, rounded=0, background=1, ignoreclick=1)
box("stripe", "panel", [700, 60, 60, 10], 1, 0, pres=[0, 0, W, 4],
    bgcolor=ORANGE, mode=0, rounded=0, background=1, ignoreclick=1)
box("title", "comment", [700, 80, 100, 30], 1, 0, pres=[10, 10, 130, 30],
    text="RipCord", fontname="Arial Black", fontsize=20.0, textcolor=CREAM, ignoreclick=1)
box("sub", "comment", [700, 115, 140, 18], 1, 0, pres=[12, 38, 130, 18],
    text="TAPE STOP", fontname="Arial Bold", fontsize=9.0, textcolor=ORANGE, ignoreclick=1)

# ---------------- controls ----------------
PULL_RECT = [150, 12, 140, 44]
box("pull", "live.text", [20, 20, 80, 40], 1, 2, ["", ""], pres=PULL_RECT,
    mode=1, text="PULL", texton="STOPPING", varname="Pull", parameter_enable=1,
    ignoreclick=1, fontname="Arial Black", fontsize=13.0,
    bgcolor=[0.22, 0.2, 0.18, 1.0], bgoncolor=ORANGE, activebgcolor=[0.22, 0.2, 0.18, 1.0],
    activebgoncolor=ORANGE, textcolor=CREAM, textoncolor=DARK, bordercolor=MID,
    saved_attribute_attributes=param("Pull", "Pull", 2, 0, 1, 0, 0, ["off", "on"]))
# invisible click surface over PULL: reports mouse-down AND mouse-up (for Hold mode)
box("pullclick", "ubutton", [20, 140, 80, 40], 1, 4, ["bang", "bang", "", "int"], pres=PULL_RECT,
    hilite=0)

switch_common = dict(mode=1, parameter_enable=1, fontname="Arial Bold", fontsize=9.0,
                     bgcolor=[0.22, 0.2, 0.18, 1.0], bgoncolor=ORANGE,
                     activebgcolor=[0.22, 0.2, 0.18, 1.0], activebgoncolor=ORANGE,
                     textcolor=MID, textoncolor=DARK, bordercolor=MID)
box("hold", "live.text", [120, 140, 60, 18], 1, 2, ["", ""], pres=[302, 12, 80, 19],
    text="HOLD", texton="HOLD", varname="Hold Mode",
    saved_attribute_attributes=param("Hold Mode", "Hold", 2, 0, 1, 0, 0, ["off", "on"]),
    **switch_common)
box("spin", "live.text", [200, 140, 60, 18], 1, 2, ["", ""], pres=[302, 37, 80, 19],
    text="SPIN UP", texton="SPIN UP", varname="Spin Up",
    saved_attribute_attributes=param("Spin Up", "Spin Up", 2, 0, 1, 0, 0, ["off", "on"]),
    **switch_common)

DIVS = ["2 Bar", "1 Bar", "1/2", "1/4", "1/8", "1/16", "1/32"]
dial_common = dict(parameter_enable=1, showname=1, shownumber=1,
                   activedialcolor=ORANGE, activeneedlecolor=CREAM, textcolor=CREAM,
                   fontname="Arial Bold", fontsize=10.0)
def dial(id, x_patch, x_pres, longname, short, ptype, mmin, mmax, init, unit=0, enum=None):
    box(id, "live.dial", [x_patch, 20, 44, 48], 1, 2, ["", "float"], pres=[x_pres, 80, 60, 72],
        varname=longname, saved_attribute_attributes=param(longname, short, ptype, mmin, mmax, init, unit, enum),
        **dial_common)
dial("rate",   300, 14,  "Stop Rate", "Stop",    2, 0, 6, 1, enum=DIVS)
dial("curve",  380, 90,  "Curve",     "Curve",   1, -100, 100, 0)
dial("uprate", 460, 166, "Up Rate",   "Up Rate", 2, 0, 6, 3, enum=DIVS)
dial("drive",  540, 242, "Drive",     "Drive",   0, 0, 100, 0, unit=5)
dial("wet",    620, 318, "Dry/Wet",   "Dry/Wet", 0, 0, 100, 100, unit=5)

# ---------------- PULL click logic ----------------
# Hold off: mouse-down toggles PULL.  Hold on: mouse-down = on, mouse-up = off.
obj("hold+1", "+ 1", [120, 180, 30, 22], 2, 1, ["int"])
obj("downgate", "gate 2 1", [20, 220, 50, 22], 2, 2)
obj("upgate", "gate 1", [110, 220, 40, 22], 2, 1)
obj("t1", "t 1", [60, 255, 25, 22], 1, 1, ["int"])
obj("t0", "t 0", [110, 255, 25, 22], 1, 1, ["int"])
wire("hold", 0, "hold+1", 0); wire("hold+1", 0, "downgate", 0)
wire("hold", 0, "upgate", 0)
wire("pullclick", 1, "downgate", 1)      # mouse-down
wire("pullclick", 0, "upgate", 1)        # mouse-up
wire("downgate", 0, "pull", 0)           # toggle mode: bang flips PULL
wire("downgate", 1, "t1", 0); wire("t1", 0, "pull", 0)
wire("upgate", 0, "t0", 0); wire("t0", 0, "pull", 0)

# ---------------- message plumbing ----------------
obj("p-pull", "prepend engage", [20, 300, 95, 22], 1, 1)
obj("p-spin", "prepend spin", [200, 300, 80, 22], 1, 1)
obj("p-active", "prepend active", [460, 0, 90, 22], 1, 1)
obj("p-rate", "prepend rate", [300, 100, 80, 22], 1, 1)
obj("s-curve", "/ 100.", [380, 80, 45, 22], 2, 1)
obj("p-curve", "prepend curve", [380, 110, 85, 22], 1, 1)
obj("p-uprate", "prepend uprate", [460, 100, 90, 22], 1, 1)
obj("s-drive", "/ 100.", [540, 80, 45, 22], 2, 1)
obj("p-drive", "prepend drive", [540, 110, 85, 22], 1, 1)
obj("s-wet", "/ 100.", [620, 80, 45, 22], 2, 1)
obj("p-wet", "prepend wet", [620, 110, 75, 22], 1, 1)
wire("pull", 0, "p-pull", 0)
wire("spin", 0, "p-spin", 0)
wire("spin", 0, "p-active", 0); wire("p-active", 0, "uprate", 0)   # grey out Up Rate when Spin Up is off
wire("rate", 0, "p-rate", 0)
wire("curve", 0, "s-curve", 0); wire("s-curve", 0, "p-curve", 0)
wire("uprate", 0, "p-uprate", 0)
wire("drive", 0, "s-drive", 0); wire("s-drive", 0, "p-drive", 0)
wire("wet", 0, "s-wet", 0); wire("s-wet", 0, "p-wet", 0)

# tempo from Live
obj("thisdev", "live.thisdevice", [720, 200, 90, 22], 1, 3, ["bang", "int", "int"])
obj("metro", "metro 200 @active 1", [720, 240, 115, 22], 2, 1, ["bang"])
obj("transport", "transport", [720, 275, 120, 22], 2, 9, ["int", "int", "float", "float", "float", "", "int", "float", ""])
obj("change", "change 0.", [820, 310, 60, 22], 1, 3, ["", "int", "int"])
obj("p-bpm", "prepend bpm", [820, 340, 80, 22], 1, 1)
wire("metro", 0, "transport", 0)
wire("transport", 4, "change", 0)
wire("change", 0, "p-bpm", 0)

# push every knob's value once the device has loaded (dials only: a bang would flip a toggle)
obj("loadtrig", "t b b b b b b", [720, 380, 130, 22], 1, 6, ["bang"] * 6)
wire("thisdev", 0, "loadtrig", 0)
wire("loadtrig", 5, "transport", 0)
for i, d in enumerate(("rate", "curve", "uprate", "drive", "wet")):
    wire("loadtrig", 4 - i, d, 0)

# audio
obj("plugin", "plugin~", [20, 360, 55, 22], 2, 2, ["signal", "signal"])
boxes.append({"box": {"id": "gen", "maxclass": "newobj", "text": "gen~", "numinlets": 2,
                      "numoutlets": 2, "outlettype": ["signal", "signal"],
                      "patching_rect": [20.0, 410.0, 300.0, 22.0], "patcher": gen_patcher}})
obj("plugout", "plugout~", [20, 460, 55, 22], 2, 0)
wire("plugin", 0, "gen", 0); wire("plugin", 1, "gen", 1)
wire("gen", 0, "plugout", 0); wire("gen", 1, "plugout", 1)
for src in ("p-pull", "p-spin", "p-rate", "p-curve", "p-uprate", "p-drive", "p-wet", "p-bpm"):
    wire(src, 0, "gen", 0)

patcher = {"patcher": {
    "fileversion": 1,
    "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1},
    "classnamespace": "box",
    "rect": [100.0, 100.0, 1000.0, 600.0],
    "openrect": [0.0, 0.0, 0.0, 169.0],
    "bglocked": 0, "openinpresentation": 1,
    "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial Bold",
    "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1, "objectsnaponopen": 1,
    "statusbarvisible": 2, "toolbarvisible": 1, "boxanimatetime": 500,
    "enablehscroll": 1, "enablevscroll": 1, "devicewidth": 392.0,
    "description": "RipCord - tape stop", "digest": "", "tags": "", "style": "",
    "subpatcher_template": "",
    "boxes": boxes, "lines": lines,
    "dependency_cache": [], "latency": 0,
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}},
                "layout": {}, "searchpath": {}, "detailsvisible": 0,
                "amxdtype": 1633771873, "readonly": 0, "devpathtype": 0, "devpath": ".",
                "sortmode": 0, "viewmode": 0},
    "autosave": 0,
}}

body = (json.dumps(patcher, indent="\t") + "\n").encode() + b"\x00"
header = (b"ampf" + struct.pack("<I", 4) + b"aaaa" + b"meta" + struct.pack("<I", 4)
          + b"\x00\x00\x00\x00" + b"ptch" + struct.pack("<I", len(body)))
with open(os.path.join(HERE, "RipCord.amxd"), "wb") as f:
    f.write(header + body)
with open(os.path.join(HERE, "RipCord.maxpat"), "w") as f:
    json.dump(patcher, f, indent="\t")
print("wrote RipCord.amxd", len(header + body), "bytes,", len(boxes), "objects,", len(lines), "cords")
