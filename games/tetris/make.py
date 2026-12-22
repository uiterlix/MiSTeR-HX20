#!/usr/bin/env python3
"""Builds TETRIS: tetris.asm -> TETRIS.BAS, TETRISG.BAS and tetris.img.

usage: make.py [OUTPUT DIRECTORY]

TETRIS.BAS (played with characters) and TETRISG.BAS (with colour graphics) are
BASIC programs, as text, that carry the machine code; tetris.img is a floppy
disk with both, for drive B: of the TF-20.
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../lib"))
sys.dont_write_bytecode = True
from program import basic, disk                                     # noqa: E402

out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "../HX20")
os.makedirs(out, exist_ok=True)
src = os.path.join(here, "tetris.asm")
title = "TETRIS FOR THE HX-20 WITH ITS EXTERNAL DISPLAY"
keys = ["K:LEFT   L:RIGHT", "Z:DOWN   SPACE:DROP", "P:PAUSE  Q:QUIT"]
disk(os.path.join(out, "tetris.img"), {
    "TETRIS.BAS": basic(src, title, ["TETRIS     A:TURN"] + keys, "1,0", GFX=0),
    "TETRISG.BAS": basic(src, title + ", COLOUR GRAPHICS", ["A:TURN   C:COLOURS"] + keys, "0,1", GFX=1),
})
