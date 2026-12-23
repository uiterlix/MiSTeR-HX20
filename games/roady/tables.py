#!/usr/bin/env python3
"""Makes tables.asm for ROADY.

roads    a column of the road, 4 bytes from top to bottom, for each of three
         widths, each place of its upper edge (16 bytes) and each variant
variant  which of the four for each of 32 columns of the world: kerb, centre
         line, plain, grass. The longer such a pattern is, the fewer bytes change
         when it moves.
figures  address, width; a column is the figure and all it covers
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../lib"))
sys.dont_write_bytecode = True
from font import columns, fcb, fontdata                             # noqa: E402

WIDTHS = 24, 22, 20                     # between the edges
FIGURES = [("mycar", """
.###...###..
############
####....#.##
####....#.##
####....#.##
############
.###...###..
"""), ("car", """
.###...###..
############
#..#.....#.#
#..#.....#.#
#..#.....#.#
############
.###...###..
"""), ("truck", """
.###.....###..###...
###############.###.
#.............#.#..#
#.............###..#
#.............#.#..#
###############.###.
.###.....###..###...
"""), ("weaver", """
.###...###..
############
#..........#
#.########.#
#..........#
############
.###...###..
"""), ("oil", """
...##.##..
.##.##.##.
##.##.##.#
.##.##.##.
..##.##...
"""), ("heart", """
.##...##.
####.####
#########
.#######.
..#####..
...###...
....#....
"""), ("up", """
......##....
..##.#####..
...#######.#
.#####..###.
#######.##..
.#####.#....
..#..##.....
"""), ("down", """
..#..##.....
.#####.#....
#######.##..
.#####..###.
...#######.#
..##.#####..
......##....
"""), ("bang", """
#...#..#...#
.#.##.##.#..
..########.#
###.####.##.
..#######..#
.#.##.###.#.
#...#..#...#
""")]


def road(w, t, kind):
    dots = {t, t + w + 1}
    if kind == 0:
        dots |= {t - 1, t + w + 2}
    if kind == 1:
        dots |= {t + 1 + w // 2}
    if kind == 3:
        dots |= {t - 4, t + w + 5}
    v = sum(1 << d for d in dots if 0 <= d < 32)
    return [v >> s & 255 for s in (0, 8, 16, 24)]


def rows(text):
    return [r for r in text.split("\n") if r]


def filled(fig):
    """All between the first and the last dot of each row."""
    return ["".join("#" if 0 <= r.find("#") <= i <= r.rfind("#") else "." for i in range(len(r))) for r in fig]


with open(os.path.join(here, "tables.asm"), "w") as f:
    f.write("; Made by tables.py.\n")
    for w in WIDTHS:
        fcb(f, "road%d" % w, [b for t in range(31 - w) for k in range(4) for b in road(w, t, k)], 16)
    fcb(f, "variant", [4 * v for v in [1] * 8 + [2] * 5 + [3] + [2] * 2 + [0] * 5 + [2] * 11], 16)
    for i, (name, text) in enumerate(FIGURES):
        f.write("%-7s FDB f_%s\n        FCB %d\n" % ("" if i else "figures", name, len(rows(text)[0])))
    for name, text in FIGURES:
        fig = rows(text)
        fcb(f, "f_" + name, [b for u, m in zip(columns(fig), columns(filled(fig))) for b in (u, m)], 16)
    fcb(f, "font", fontdata(), 12)
