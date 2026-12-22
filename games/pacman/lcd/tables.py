#!/usr/bin/env python3
"""Turns maze.txt and figures.txt into tables.asm.

usage: tables.py          (run it after a change of one of them)

The map has 15 x 5 cells; a 16th column stands for the way round through the
tunnel, outside the screen. The tables: exits and home as in ../maze.py;
mazebits, the picture of the walls, four rows of 91 bytes; figs, the figures,
five columns each; font, 0-9 and A-Z, three columns each. Bit 0 is on top.
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, ".."))
sys.dont_write_bytecode = True
from maze import analyse, table                                     # noqa: E402

W, H, CELL = 15, 5, 6
FONT = """
.#. .#. ##. ##. #.# ### .## ### ### ### .#. ##. .## ##. ### ### .## #.# ### ..# #.# #.. #.# ##. .#. ##. .#. ##. .## ### #.# #.# #.# #.# #.# ###
#.# ##. ..# ..# #.# #.. #.. ..# #.# #.# #.# #.# #.. #.# #.. #.. #.. #.# .#. ..# #.# #.. ### #.# #.# #.# #.# #.# #.. .#. #.# #.# #.# #.# #.# ..#
#.# .#. .#. .#. ### ##. ### .#. ### ### ### ##. #.. #.# ##. ##. #.# ### .#. ..# ##. #.. ### #.# #.# ##. #.# ##. .#. .#. #.# #.# ### .#. .#. .#.
#.# .#. #.. ..# ..# ..# #.# .#. #.# ..# #.# #.# #.. #.# #.. #.. #.# #.# .#. #.# #.# #.. #.# #.# #.# #.. ### #.# ..# .#. #.# #.# ### #.# .#. #..
.#. ### ### ##. ..# ##. ### .#. ### ##. #.# ##. .## ##. ### #.. .## #.# ### .#. #.# ### #.# #.# .#. #.. .## #.# ##. .#. ### .#. #.# #.# .#. ###
"""


def columns(rows):
    return [sum((r[x] == "#") << y for y, r in enumerate(rows)) for x in range(len(rows[0]))]


def fcb(f, name, data, n):
    for i in range(0, len(data), n):
        f.write("%-7s FCB %s\n" % ("" if i else name, ",".join("$%02X" % b for b in data[i:i + n])))


up, left, door, ex, home = analyse(os.path.join(here, "maze.txt"), W, H, 1)
dots = [["."] * (W * CELL + 1) for _ in range(32)]
for r in range(H + 1):
    for c in range(W):
        if up[r][c]:
            for i in range(CELL + 1):
                if (c, r) != door or i % 2:
                    dots[r * CELL][c * CELL + i] = "#"
for r in range(H):
    for c in range(W + 1):
        if left[r][c]:
            for i in range(CELL + 1):
                dots[r * CELL + i][c * CELL] = "#"

figs, names = [], []
block = []
for line in open(os.path.join(here, "figures.txt")).read().split("\n") + [""]:
    if line and line[0] != ";":
        block.append(line.split())
    elif block:
        names += block[0]
        for i in range(len(block[0])):
            figs += columns([r[i] for r in block[1:]])
        block = []
glyphs = [r.split() for r in FONT.strip().split("\n")]

with open(os.path.join(here, "tables.asm"), "w") as f:
    f.write("; Made by tables.py from maze.txt and figures.txt.\n")
    table(f, "exits", ex, W + 1, H)
    table(f, "home", home, W + 1, H)
    for p in range(4):
        fcb(f, "" if p else "mazebits", columns(dots[8 * p:8 * p + 8]), 13)
    for i, n in enumerate(names):
        f.write("F_%-7s EQU %d\n" % (n.upper(), i))
    fcb(f, "figs", figs, 5)
    fcb(f, "font", [b for i in range(36) for b in columns([r[i] for r in glyphs])], 12)
print("%d figures" % len(names))
