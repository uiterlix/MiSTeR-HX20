#!/usr/bin/env python3
"""Builds PACMAN: pacman.asm -> PACMAN.BAS on the floppy disk image pacman.img.

usage: make.py [OUTPUT DIRECTORY]

PACMAN.BAS is a BASIC program, as text, that carries the machine code; the disk
is for drive B: of the TF-20.
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../lib"))
sys.dont_write_bytecode = True
from program import basic, disk                                     # noqa: E402

out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "../HX20")
os.makedirs(out, exist_ok=True)
disk(os.path.join(out, "pacman.img"), {
    "PACMAN.BAS": basic(os.path.join(here, "pacman.asm"), "PACMAN FOR THE HX-20 WITH ITS EXTERNAL DISPLAY",
                        ["A:UP     C:COLOURS", "K:LEFT   L:RIGHT", "Z:DOWN   SPACE:GO", "P:PAUSE  Q:QUIT"], "0,1"),
})
