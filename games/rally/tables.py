#!/usr/bin/env python3
"""Makes tables.asm for RALLY.

rowtab  for each of the road's 24 rows of dots, from the horizon down, 8 bytes:
        address of its row of bytes, its bit, half the road's width, distance,
        8 if its stripes can be seen, and two filled in by the program
rowof   row at distance 2n
figures the other cars, near to far: address, width, half of it, height - 1;
        figof, heartof: which one for a row; a column is the figure and all it covers
hills   the horizon, 128 columns; bang: figure and mask, two bytes a column
owncar, drawsky: code, a line for each byte, which takes a third of the time a
        loop would
"""
import math
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../lib"))
sys.dont_write_bytecode = True
from font import columns, fcb, fontdata                             # noqa: E402

ROWS, DEPTH = 24, 750
CAR = """
...###########...
..#...........#..
..#...........#..
.###############.
##.###########.##
#...#########...#
#################
.###.........###.
.###.........###.
"""
BANG = """
.......#.........
..#....#....#....
...#...#...#...#.
....#.....#...#..
.#.....##....#...
..##.######.#....
....#..#..###..##
##.##.###.#.##...
...###.#.####....
.#..##.###.##.##.
#..####.#####....
..#.##.##.##..#..
.#...#######...#.
...#.#.##.#.#....
..#...#..#...#...
.#...#....#...#..
"""
# seen from behind, the lighter ones; from this row of dots on
OTHERS = {20: """
...###########...
..#...........#..
.###############.
#...............#
#.##.........##.#
#...............#
#################
.###.........###.
""", 16: """
..#########..
.#.........#.
#############
#.#.......#.#
#...........#
#############
.##.......##.
""", 13: """
..#######..
.#.......#.
###########
#.#.....#.#
###########
.##.....##.
""", 10: """
..#####..
.#.....#.
#########
#.#...#.#
##.....##
""", 7: """
.#####.
#.....#
#######
.#...#.
""", 4: """
.###.
#####
#...#
""", 2: """
###
#.#
""", 0: """
##
"""}

# larger than life, to be seen in time
HEARTS = {14: """
.##...##.
####.####
#########
#########
.#######.
..#####..
...###...
....#....
""", 8: """
.##.##.
#######
#######
.#####.
..###..
...#...
""", 4: """
##.##
#####
.###.
..#..
""", 2: """
#.#
###
.#.
""", 0: """
#
"""}


def rows(text):
    return [r for r in text.split("\n") if r]


def filled(fig):
    """All between the first and the last dot of each row."""
    return ["".join("#" if 0 <= r.find("#") <= i <= r.rfind("#") else "." for i in range(len(r))) for r in fig]


def big(text):
    fig = rows(text)
    fig = ["." * 17] * (16 - len(fig)) + fig
    sol = filled(fig)
    return [b for u, d, m, w in zip(columns(fig[:8]), columns(fig[8:]), columns(sol[:8]), columns(sol[8:]))
            for b in (u, d, 255 - m, 255 - w)]


dist = [min(255, round(DEPTH / (r + 1) - DEPTH / ROWS)) for r in range(ROWS)]
hill = [4 + 1.8 * math.sin(2 * math.pi * x / 64) + 1.6 * math.sin(2 * math.pi * x * 5 / 128 + 1) for x in range(128)]
top = [max(0, min(7, round(8 - h))) for h in hill]

with open(os.path.join(here, "tables.asm"), "w") as f:
    f.write("; Made by tables.py.\n")
    for r in range(ROWS):
        f.write("%-7s FDB buf+%d\n        FCB $%02X,%d,%d,%d,0,0\n" % (
            "" if r else "rowtab", 200 * (r // 8 + 1), 1 << r % 8, 1 + round(r * 39 / 23), dist[r], 8 if r > 6 else 0))
    fcb(f, "rowof", [max(r for r in range(ROWS) if dist[r] >= 2 * n or r == 0) for n in range(128)], 16)
    fcb(f, "hills", [sum(1 << y for y in range(8) if y == t or min(t, top[x - 1]) < y < max(t, top[x - 1])) for x, t in enumerate(top)] * 2, 16)
    fcb(f, "bang", big(BANG), 16)
    sets = [("figof", "fig", OTHERS), ("heartof", "heart", HEARTS)]
    n = 0
    for of, name, figs in sets:
        first = sorted(figs, reverse=True)
        for r in first:
            fig = rows(figs[r])
            f.write("%-7s FDB %s%d\n        FCB %d,%d,%d\n" % (
                "figures" if of == "figof" and r == first[0] else "", name, r, len(fig[0]), len(fig[0]) // 2, len(fig) - 1))
    for of, name, figs in sets:
        first = sorted(figs, reverse=True)
        fcb(f, of, [5 * (n + next(i for i, k in enumerate(first) if r >= k)) for r in range(ROWS)], 12)
        n += len(first)
        for r in first:
            fig = rows(figs[r])
            fcb(f, "%s%d" % (name, r), [b for u, m in zip(columns(fig), columns(filled(fig))) for b in (u, m)], 16)
    fcb(f, "font", fontdata(), 12)
    f.write("owncar\n")
    d = big(CAR)
    for x in range(17):
        for half in 0, 1:
            fig, mask = d[4 * x + half], d[4 * x + 2 + half]
            at = "buf+%d" % (200 * (2 + half) + 2 + 37 + x)
            if mask == 255:
                continue
            f.write("        LDAA #$%02X\n" % fig if mask == 0 else "        LDAA %s\n        ANDA #$%02X\n        ORAA #$%02X\n" % (at, mask, fig))
            f.write("        STAA %s\n" % at)
    f.write("        RTS\ndrawsky\n")
    for x in range(0, 90, 2):
        f.write("        LDD %d,X\n        STD buf+%d\n" % (x, x + 2))
    f.write("        RTS\n")
