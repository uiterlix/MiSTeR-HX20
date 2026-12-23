#!/usr/bin/env python3
"""Makes tables.asm for NOVA.

figures  address, width, lowest place of the top row; a column is the figure
         and all it covers
topbits  a column of the ceiling, 0 to 15 dots thick: rows 0-15 as two bytes
botbits  a column of the ground from row 16 to 32 on: rows 16-31
sines    32 steps of a flight up and down
"""
import math
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../lib"))
sys.dont_write_bytecode = True
from font import columns, fcb, fontdata                             # noqa: E402

FIGURES = [("ship", """
##.........
.###.......
#######.##.
.##########
..#####....
"""), ("fan", """
...###..
.##..##.
##.##.##
##.##.##
.##..##.
...###..
"""), ("chaser", """
....###.
..####..
####.###
####.###
..####..
....###.
"""), ("gun", """
.#......
..#.....
...####.
..######
.##.##.#
########
"""), ("roofgun", """
########
.##.##.#
..######
...####.
..#.....
.#......
"""), ("walker", """
..####..
.##..##.
########
..####..
.##..##.
.#....#.
"""), ("dasher", """
......##
..#####.
########
########
..#####.
......##
"""), ("carrier", """
.######.
#......#
#.####.#
#.####.#
#......#
.######.
"""), ("capsule", """
..####..
.#....#.
#..##..#
#..##..#
.#....#.
..####..
"""), ("bang1", """
........
..#.##..
.##..##.
...##...
.##.###.
..#..#..
"""), ("bang2", """
#..#...#
.#....#.
...#....
#.....##
..#..#..
.#..#..#
"""), ("ball", """
.##.
####
####
.##.
"""), ("barrier", """
##.
.##
..#
..#
..#
.##
##.
""")]

BOSS = """
..........############..
......######........####
...####....#######.....#
.###....###.....####...#
##....###..........##..#
.######..#########..####
....##..##.......##..##.
.....#..#..###....#..##.
........#.#####...######
........#.#####...######
........#.#####...######
.....#..#..###....#..##.
....##..##.......##..##.
.######..#########..####
##....###..........##..#
.###....###.....####...#
...####....#######.....#
......######........####
..........############..
"""


def rows(text):
    return [r for r in text.split("\n") if r]


def filled(fig):
    """All between the first and the last dot of each row."""
    return ["".join("#" if 0 <= r.find("#") <= i <= r.rfind("#") else "." for i in range(len(r))) for r in fig]


boss = rows(BOSS)
figs = [(n, rows(t), 0) for n, t in FIGURES] + [("boss%d" % i, boss[8 * i:8 * i + 8], 0) for i in range(3)]
with open(os.path.join(here, "tables.asm"), "w") as f:
    f.write("; Made by tables.py.\n")
    for i, (name, fig, _) in enumerate(figs):
        assert len({len(r) for r in fig}) == 1, name
        f.write("%-7s FDB f_%s\n        FCB %d,%d\n" % ("" if i else "figures", name, len(fig[0]), 32 - len(fig)))
    for name, fig, _ in figs:
        fcb(f, "f_" + name, [b for u, m in zip(columns(fig), columns(filled(fig))) for b in (u, m)], 16)
    fcb(f, "topbits", [b for t in range(16) for b in (((1 << t) - 1) & 255, ((1 << t) - 1) >> 8)], 16)
    fcb(f, "botbits", [b for t in range(17) for b in ((0xFFFF << t & 0xFFFF) & 255, (0xFFFF << t & 0xFFFF) >> 8)], 16)
    fcb(f, "sines", [round(6 - 6 * math.cos(i * math.pi / 16)) for i in range(32)], 16)
    fcb(f, "font", fontdata(), 12)
