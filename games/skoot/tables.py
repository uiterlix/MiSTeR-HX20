#!/usr/bin/env python3
"""Makes tables.asm for SKOOT.

figures  addresses; a column is the figure and all it covers
tiles    the squares, eight columns each: floor, floor that moves up, right,
         left, down, the 14 kinds of block, the fruit
boards   half a byte for each square, then the squares of the player, the fruit,
         the robots and the hearts (0: none), numbered as in skoot.asm
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../lib"))
sys.path.insert(0, here)
sys.dont_write_bytecode = True
from boards import BOARDS, board                                    # noqa: E402
from font import columns, fcb, fontdata                             # noqa: E402

FIGURES = [("up1", """
..#..#..
...##...
.######.
########
########
########
.######.
.##..##.
"""), ("up2", """
.#....#.
..#..#..
.######.
########
########
########
.######.
..####..
"""), ("right1", """
.#..#...
..##....
.######.
###.#.##
###.#.##
########
.######.
.##..##.
"""), ("right2", """
#..#....
.##.....
.######.
###.#.##
###.#.##
########
.######.
..####..
"""), ("left1", """
...#..#.
....##..
.######.
##.#.###
##.#.###
########
.######.
.##..##.
"""), ("left2", """
....#..#
.....##.
.######.
##.#.###
##.#.###
########
.######.
..####..
"""), ("down1", """
..#..#..
...##...
.######.
#.####.#
#.####.#
########
.#....#.
.##..##.
"""), ("down2", """
.#....#.
..#..#..
.######.
#.####.#
#.####.#
########
.#....#.
..####..
"""), ("puff1", """
#..#..#.
.#...#..
..#.#..#
#..#....
...##.#.
.#....#.
#..#...#
..#..#..
"""), ("puff2", """
#.....#.
........
...#....
#......#
.....#..
.#......
.......#
#...#...
"""), ("robot1", """
.######.
.#....#.
.#.##.#.
.#....#.
########
#.#..#.#
.######.
##....##
"""), ("robot2", """
.######.
.#....#.
.##..##.
.#....#.
########
#.#..#.#
.######.
.##..##.
"""), ("droid1", """
#......#
.#.##.#.
..####..
.#....#.
.#.#..#.
.#....#.
.######.
#.#..#.#
"""), ("droid2", """
#......#
.#.##.#.
..####..
.#....#.
.#..#.#.
.#....#.
.######.
.#.##.#.
"""), ("scared1", """
.#.#.#.#
#.......
..#..#.#
#.#..#..
.......#
#.#.#...
.#.#.#.#
#......#
"""), ("scared2", """
#.#.#.#.
.......#
#.#..#..
..#..#.#
#.......
...#.#.#
#.#.#.#.
.#....#.
"""), ("heart1", """
.##..##.
########
#..#####
########
.######.
..####..
...##...
........
"""), ("heart2", """
........
.##..##.
.#.###..
.######.
..####..
...##...
........
........
""")]

FLOORS = ["""
........
........
........
........
........
........
........
........
""", """
........
...#....
..#.#...
.#...#..
...#....
..#.#...
.#...#..
........
""", """
........
.#..#...
..#..#..
...#..#.
..#..#..
.#..#...
........
........
""", """
........
...#..#.
..#..#..
.#..#...
..#..#..
...#..#.
........
........
""", """
........
.#...#..
..#.#...
...#....
.#...#..
..#.#...
...#....
........
"""]

BLOCKS = {1: """
########
#......#
#..##..#
#.####.#
#..##..#
#..##..#
#......#
########
""", 2: """
########
#......#
#...#..#
#.####.#
#.####.#
#...#..#
#......#
########
""", 3: """
########
#......#
#..#...#
#.####.#
#.####.#
#..#...#
#......#
########
""", 4: """
########
#......#
#..##..#
#..##..#
#.####.#
#..##..#
#......#
########
""", 5: """
########
#......#
#......#
#..##..#
#..##..#
#......#
#......#
########
""", 6: """
###.####
###.####
........
#.####.#
#.####.#
........
###.####
###.####
""", 13: """
..####..
.######.
###..###
##....##
##....##
###..###
.######.
..####..
""", 14: """
########
#.#.#.##
##.#.#.#
#.#.#.##
##.#.#.#
#.#.#.##
##.#.#.#
########
"""}

FRUIT = ["""
....##..
...#....
.##.##..
#######.
#######.
#######.
.#####..
..#.#...
""", """
......#.
...###..
..#####.
.######.
.######.
.#####..
..###...
........
""", """
....###.
...#.#..
..#..#..
.#...#..
###.###.
###.###.
###.###.
.#...#..
""", """
...##...
.######.
##.##.##
.######.
.##.##..
..####..
..##....
...#....
"""]

HALF = dict(zip(".^><vURLDobx#", range(13)))
HALF.update(h=9, B=10, X=11)


def rows(text):
    r = [r for r in text.split("\n") if r]
    assert len(r) == 8 and all(len(x) == 8 for x in r), text
    return r


def filled(fig):
    """All between the first and the last dot of each row."""
    return ["".join("#" if 0 <= r.find("#") <= i <= r.rfind("#") else "." for i in range(8)) for r in fig]


def pack(n):
    s = "".join(board(n))
    half = [HALF.get(c, 0) for c in s] + [0]
    at = lambda c: [i // 11 * 12 + i % 11 + 13 for i, k in enumerate(s) if k in c]
    data = [half[i] << 4 | half[i + 1] for i in range(0, 122, 2)]
    return data + at("@") + [at(c)[0] for c in "1234"] + at("r") + (at("hBX") + [0] * 4)[:4]


if __name__ == "__main__":
    with open(os.path.join(here, "tables.asm"), "w") as f:
        f.write("; Made by tables.py.\n")
        for i, (name, _) in enumerate(FIGURES):
            f.write("%-7s FDB f_%s\n" % ("" if i else "figures", name))
        for i, (name, text) in enumerate(FIGURES):
            fig = rows(text)
            f.write("F_%-9s EQU %d\n" % (name.upper(), i))
            fcb(f, "f_" + name, [b for u, m in zip(columns(fig), columns(filled(fig))) for b in (u, m)], 16)
        blank = FLOORS[0]
        tiles = FLOORS + [BLOCKS.get(k, blank) for k in range(1, 15)]
        f.write("T_FRUIT EQU %d\n" % len(tiles))
        fcb(f, "tiles", [b for t in tiles + FRUIT for b in columns(rows(t))], 8)
        packed = [pack(n) for n in range(len(BOARDS))]
        f.write("BOARDLEN EQU %d\n" % len(packed[0]))
        for i, p in enumerate(packed):
            fcb(f, "" if i else "boards", p, 25)
        fcb(f, "font", fontdata(), 12)
