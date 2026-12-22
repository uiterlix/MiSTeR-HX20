#!/usr/bin/env python3
"""Turns maze.txt into maze.asm, the tables of the game.

usage: maze.py            (run it after a change of the map)

The map has 11 x 9 cells; == is the door of the ghosts' house. The tables:
exits   per cell the open sides: 1 up, 2 left, 4 down, 8 right
walls   lines in units of cells, column * 16 + row of both ends
home    per cell the way to the house: 0 up, 1 left, 2 down, 3 right
"""
import os
import sys


def analyse(path, w, h, outside=0):
    """The map's walls (above and left of each cell), exits and ways home.

    outside: columns beyond the last one, where the tunnel leads through.
    """
    rows = [r.ljust(3 * w + 1) for r in open(path).read().split("\n")]
    up = [[rows[2 * r][3 * c + 1:3 * c + 3] != "  " for c in range(w)] for r in range(h + 1)]
    left = [[rows[2 * r + 1][3 * c] != " " for c in range(w + 1)] for r in range(h)]
    door = next((c, r) for r in range(h) for c in range(w) if rows[2 * r][3 * c + 1:3 * c + 3] == "==")
    house = {(door[0] + i, door[1]) for i in (-1, 0, 1)}
    gate = (door[0], door[1] - 1)
    total = w + outside

    def step(c, r, d):
        return ((c + (-1 if d == 1 else d == 3)) % total, r + (-1 if d == 0 else d == 2))

    ex = {}
    for r in range(h):
        for c in range(w):
            e = (not up[r][c]) | (not left[r][c]) << 1 | (not up[r + 1][c]) << 2 | (not left[r][c + 1]) << 3
            ex[c, r] = e | (1 if (c, r) == door else 0)
        for c in range(w, total):
            ex[c, r] = 0 if left[r][0] else 10
    dist, todo = {gate: 0}, [gate]
    for p in todo:                                      # breadth first from the door
        for d in range(4):
            q = step(*p, d)
            if ex[p] >> d & 1 and q not in dist:
                dist[q] = dist[p] + 1
                todo.append(q)
    for p, e in ex.items():
        if p not in house and (p[0] < w or e):
            if p not in dist or bin(e).count("1") < 2:
                sys.exit("cell %d,%d cannot be reached or is a dead end" % p)
    home = {p: 2 if p == gate else 0 if p in house or not e else
            min((dist[step(*p, d)], d) for d in range(4) if e >> d & 1)[1] for p, e in ex.items()}
    return up, left, door, ex, home


def table(f, name, t, w, h):
    for r in range(h):
        f.write("%-7s FCB %s\n" % (name if r == 0 else "", ",".join("$%02X" % t[c, r] for c in range(w))))


def main():
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    up, left, door, ex, home = analyse("maze.txt", W, H)
    lines = []
    for r in range(H + 1):
        c = 0
        while c < W:
            n = c
            while n < W and up[r][n] and (n, r) != door:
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
        table(f, "exits", ex, W, H)
        table(f, "home", home, W, H)
        for i in range(0, len(lines), 6):
            f.write("%-7s FCB %s\n" % ("walls" if i == 0 else "", ",".join("$%X%X,$%X%X" % n for n in lines[i:i + 6])))
        f.write("wallend\n")
    print("%d wall lines" % len(lines))


W, H = 11, 9
if __name__ == "__main__":
    main()
