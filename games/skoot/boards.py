"""The boards of SKOOT, 11 x 11 squares.

.  floor         ^ v < >  floor that carries whoever stands on it
#  solid         o  block to push or break     b  to break only    x  to push only
U D L R          block that moves by itself, to push or break
h B X            o, b and x with a heart in it
1 2 3 4  fruit   r  robot     @  where the player starts

M: the right half mirrors the left one. S: the lower half is the upper one
turned around. N: as it is.
"""
MIRROR = str.maketrans("12345<>LR", "21435><RL")
TURN = str.maketrans("1234<>LR^vUD", "4321><RLv^DU")

BOARDS = [("M", """
1.o..o
.#.#.#
.r...o
o#.#o#
..h...
.#o#.@
o.....
.#.#o#
.ro...
.#.#.#
3..o.h
"""), ("S", """
1>>>>>v...2
^.....v.#..
^.#r#.v.r..
^.....v.#..
^<<.<.v<.<<
...h.@.h...
"""), ("M", """
1.x..x
.x.x.x
x.r.x.
.x.x..
..x..x
x.x..@
.X..x.
x.x.x.
.xr.x.
x.x..x
3..x.x
"""), ("M", """
1bb.b.
bbb.#b
b#b...
...b#b
.r.bB.
b#b..@
bbb.#b
b.b.bb
.rbb#b
b#.b..
3bB..b
"""), ("S", """
1.b..>>>v.2
.#b#.^.#v#.
.r...^.bv..
b#.#.^.#.#b
..h.o<<<..r
...#..@..#...
"""), ("M", """
1...U.
##o#.#
.r....
R.....
.#h#.#
.....@
.#o#.#
L.....
.r....
##o#.#
3...D.
"""), ("S", """
1.#..r<<<<<
..#.r.#...^
..o...h.2.^
###.#####.^
....b...#.^
>>>v..@..^<<<
"""), ("M", """
1..x..
.#.#..
..r.#o
.#.vvv
.x.v.@
.h.v.o
.x.v..
.#.>>.
..r.#o
.#.#..
3..x..
"""), ("S", """
.>>v#1..r..
.^.v###b##.
.^<<..o....
.#.#.#.#.#.
..r.h...>>.
2#.#.@.#.#3
"""), ("M", """
1#.R.#
.#.#.o
.o.#..
.#.r#b
.#o...
.h.#.@
.#.#..
.#.r#b
.o.#..
.#.#.o
3#.R.#
"""), ("M", """
1.x>>>
x.x^..
.x.^.r
>>>>.#
^.x.xo
^rx..@
^.X.xo
<<<<.#
.x.v..
x.xv.r
3.x>>>
"""), ("S", """
1.ob..xo..2
.#.#b#.#.#.
o.x..o..x.o
b#.#^#^#.#b
r.h..^....r
.#x#..@..#x#.
"""), ("M", """
1ooooo
oxo#oo
oo.r.#
o#.#.o
oh...o
ooo#.@
ooo..o
o#.#.o
oo.r.#
oxo#oo
3ooooB
"""), ("S", """
1....<<<<<<
####.v.r..^
2.r#.v.##.^
...h.v.#..^
.#.#.>>>v.^
...#..@..#...
"""), ("M", """
1.vb..
.#v#.D
.rv...
.>>.#o
.#..h.
.b.#.@
.#..o.
.>>.#o
.r^...
.#^#.U
3.^b..
"""), ("S", """
1x.o>>>v.r2
.x.#^.#v#..
..xR^.ov...
o#.#^<<<.#o
..r...h....
xx.#..@..#.xx
""")]


def board(n):
    """Eleven strings of eleven squares."""
    mode, text = BOARDS[n]
    r = text.strip().split("\n")
    if mode == "M":
        r = [x + x[4::-1].translate(MIRROR) for x in r]
    elif mode == "S":
        mid = r[5][:5]
        r = r[:5] + [mid + "@" + mid[::-1].translate(TURN)] + [x[::-1].translate(TURN) for x in r[4::-1]]
    assert len(r) == 11 and all(len(x) == 11 for x in r), (n + 1, r)
    s = "".join(r)
    for c, k in (("1", 1), ("2", 1), ("3", 1), ("4", 1), ("@", 1), ("r", 4)):
        assert s.count(c) == k, (n + 1, c, s.count(c), r)
    assert sum(map(s.count, "hBX")) <= 4, (n + 1, "hearts", r)
    return r
