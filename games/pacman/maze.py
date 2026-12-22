#!/usr/bin/env python3
"""Turns maze.txt into maze.asm, the tables of the game.

usage: maze.py            (in games/pacman; run it after a change of the map)

The map has 11 x 9 cells; == is the door of the ghosts' house. The tables:
exits   per cell the open sides: 1 up, 2 left, 4 down, 8 right
walls   lines in units of cells, column * 16 + row of both ends
home    per cell the way to the house: 0 up, 1 left, 2 down, 3 right
"""
import os
import sys

W, H = 11, 9
HOUSE = {(4, 4), (5, 4), (6, 4)}
os.chdir(os.path.dirname(os.path.abspath(__file__)))
rows = [r.ljust(3 * W + 1) for r in open("maze.txt").read().split("\n")]
up = [[rows[2 * r][3 * c + 1:3 * c + 3] != "  " for c in range(W)] for r in range(H + 1)]
left = [[rows[2 * r + 1][3 * c] != " " for c in range(W + 1)] for r in range(H)]
door = (5, 4)
assert rows[8][16:18] == "=="


def exits(c, r):
    e = (not up[r][c]) | (not left[r][c]) << 1 | (not up[r + 1][c]) << 2 | (not left[r][c + 1]) << 3
    return e | (1 if (c, r) == door else 0)


def step(c, r, d):
    return ((c + (-1 if d == 1 else d == 3)) % W, r + (-1 if d == 0 else d == 2))


ex = {(c, r): exits(c, r) for r in range(H) for c in range(W)}
dist, todo = {(5, 3): 0}, [(5, 3)]
for p in todo:                                          # breadth first from the door
    for d in range(4):
        q = step(*p, d)
        if ex[p] >> d & 1 and q not in dist:
            dist[q] = dist[p] + 1
            todo.append(q)
for p, e in ex.items():
    if p not in HOUSE:
        if p not in dist or bin(e).count("1") < 2:
            sys.exit("cell %d,%d cannot be reached or is a dead end" % p)
home = {p: 2 if p == (5, 3) else 0 if p in HOUSE else
        min((dist[step(*p, d)], d) for d in range(4) if ex[p] >> d & 1)[1] for p in ex}

lines = []
for r in range(H + 1):
    c = 0
    while c < W:
        n = c
        while n < W and up[r][n] and not (r == 4 and n == 5):
            n += 1
        if n > c:
            lines.append((c, r, n, r))
        c = n + 1 if n == c else n
for c in range(W + 1):
    r = 0
    while r < H:
        n = r
        while n < H and left[n][c]:
            n += 1
        if n > r:
            lines.append((c, r, c, n))
        r = n + 1 if n == r else n

with open("maze.asm", "w") as f:
    f.write("; Made by maze.py from maze.txt.\n")
    for name, t in (("exits", ex), ("home", home)):
        for r in range(H):
            f.write("%-7s FCB %s\n" % (name if r == 0 else "", ",".join("$%02X" % t[c, r] for c in range(W))))
    for i in range(0, len(lines), 6):
        f.write("%-7s FCB %s\n" % ("walls" if i == 0 else "", ",".join("$%X%X,$%X%X" % n for n in lines[i:i + 6])))
    f.write("wallend\n")
print("%d wall lines, %d cells" % (len(lines), len(dist)))
