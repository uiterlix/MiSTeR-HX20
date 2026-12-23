#!/usr/bin/env python3
"""Looks for a way to all the fruit on every board, without the robots, and
writes the keys for test_skoot.c: a line per board, U R L D, f for SPACE and -
for a step that the floor takes.

usage: solve.py OUTPUT [BOARD]
"""
import heapq
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
sys.dont_write_bytecode = True
from boards import BOARDS, board                                    # noqa: E402

STEP = (-13, 1, -1, 13)                 # up, right, left, down; opposite: 3 - d
FLOOR = {"^": 0, ">": 1, "<": 2, "v": 3}
MOVER = {"U": 0, "R": 1, "L": 2, "D": 3}
PLAIN = {"h": "o", "B": "b", "X": "x"}
PUSH, BREAK = set("oxURLD"), set("obURLD")


def load(n):
    floor, obj, start = {}, ["#"] * 169, 0
    for y, row in enumerate(board(n)):
        for x, c in enumerate(row):
            p = 13 * y + x + 14
            if c in FLOOR:
                floor[p] = FLOOR[c]
            if c == "@":
                start = p
            obj[p] = "." if c in FLOOR or c in "@r" else PLAIN.get(c, c)
    return floor, "".join(obj), start


def settle(floor, obj, moved=()):
    """What moves by itself, until it stands still, or goes round and round."""
    o = list(obj)
    for _ in range(40):
        change = False
        for p in range(168, 0, -1):
            c = o[p]
            if c in ".#1234" or not (c in MOVER or p in floor):
                continue
            own = MOVER.get(c)
            for d in ([floor[p]] if p in floor else []) + ([own] if own is not None else []):
                if p in floor and own is not None and own == 3 - floor[p]:
                    break
                if o[p + STEP[d]] == ".":
                    o[p + STEP[d]], o[p] = c, "."
                    change = True
                    break
        if not change:
            return "".join(o)
    return None                         # never ends: not for this player


def moves(floor, s):
    p, face, obj = s
    out = []
    q = p + STEP[face]
    if obj[q] in BREAK:
        o = settle(floor, obj[:q] + "." + obj[q + 1:])
        if o:
            out.append(("f", 1, (p, face, o)))
    carried = floor.get(p)
    if carried is not None and obj[p + STEP[carried]] == ".":
        return [("-", 1, (p + STEP[carried], face, obj))]
    for d in range(4):
        q = p + STEP[d]
        c = obj[q]
        if c in ".1234":
            out.append(("URLD"[d], 2, (q, d, obj[:q] + "." + obj[q + 1:])))
        elif c in PUSH and obj[q + STEP[d]] == ".":
            r = q + STEP[d]
            o = obj[:q] + "." + obj[q + 1:]
            o = o[:r] + c + o[r + 1:]
            o = settle(floor, o)
            if o:
                out.append(("URLD"[d], 3, (q, d, o)))
        elif d != face:
            out.append(("URLD"[d], 1, (p, d, obj)))
    return out


def solve(n, limit=400000):
    floor, obj, start = load(n)
    obj = settle(floor, obj)
    if obj is None:
        return None
    s = (start, 3, obj)
    fruit = lambda o: sum(map(o.count, "1234"))
    plan = ""
    while fruit(s[2]):                  # one after another: quick, and good enough
        seen, heap, k, goal = {s: None}, [(0, 0, s)], 0, None
        while heap and len(seen) < limit:
            cost, _, t = heapq.heappop(heap)
            if fruit(t[2]) < fruit(s[2]):
                goal = t
                break
            for key, c, u in moves(floor, t):
                if u not in seen:
                    seen[u] = (t, key)
                    k += 1
                    heapq.heappush(heap, (cost + c, k, u))
        if goal is None:
            return None
        path, t = "", goal
        while seen[t]:
            t, key = seen[t]
            path = key + path
        plan, s = plan + path, goal
    return plan


if __name__ == "__main__":
    which = [int(sys.argv[2]) - 1] if len(sys.argv) > 2 else range(len(BOARDS))
    bad = 0
    with open(sys.argv[1], "w") as f:
        for n in which:
            p = solve(n)
            print(n + 1, "no way found" if p is None else "%d keys: %s" % (len(p), p))
            bad += p is None
            f.write((p or "?") + "\n")
    sys.exit(bad != 0)
