#!/usr/bin/env python3
"""Builds the games: BASIC programs, as text, that carry the machine code, on
the floppy disk image games.img, for drive B: of the TF-20, and the tapes
paclcd.wav, rally.wav, roady.wav, nova.wav, kmare.wav and skoot.wav. The other tapes
were recorded on the core.

usage: make.py [OUTPUT DIRECTORY]

TETRIS.BAS   tetris/tetris.asm, played with characters on the external display
TETRISG.BAS  the same, with colour graphics
PACMAN.BAS   pacman/pacman.asm, in colour graphics on the external display
PACLCD.BAS   pacman/lcd/pacman.asm, on the HX-20's own LCD
RALLY.BAS    rally/rally.asm, the same
ROADY.BAS    roady/roady.asm, the same
NOVA.BAS     nova/nova.asm, the same
KMARE.BAS    kmare/kmare.asm, the same
SKOOT.BAS    skoot/skoot.asm, the same
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "lib"))
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(here, "../tools"))
from program import basic, disk                                     # noqa: E402
import make_tape                                                    # noqa: E402

out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "HX20")
os.makedirs(out, exist_ok=True)
tetris = os.path.join(here, "tetris/tetris.asm")
title = "TETRIS FOR THE HX-20 WITH ITS EXTERNAL DISPLAY"
keys = ["K:LEFT   L:RIGHT", "Z:DOWN   SPACE:DROP", "P:PAUSE  Q:QUIT"]
pac = ["K:LEFT   L:RIGHT", "Z:DOWN   SPACE:GO", "P:PAUSE  Q:QUIT"]
paclcd = basic(os.path.join(here, "pacman/lcd/pacman.asm"), "PACMAN FOR THE LCD OF THE HX-20",
               ["PACMAN LOADS  A:UP"] + pac, None)
rally = basic(os.path.join(here, "rally/rally.asm"), "RALLY FOR THE LCD OF THE HX-20",
              ["RALLY     C:ENGINE", "A:FASTER  Z:BRAKE", "K:LEFT    L:RIGHT", "P:PAUSE   Q:QUIT"], None)
roady = basic(os.path.join(here, "roady/roady.asm"), "ROADY FOR THE LCD OF THE HX-20",
              ["ROADY     C:ENGINE", "A:UP      Z:DOWN", "L:FASTER  K:BRAKE", "P:PAUSE   Q:QUIT"], None)
nova = basic(os.path.join(here, "nova/nova.asm"), "NOVA FOR THE LCD OF THE HX-20",
             ["NOVA A:UP   Z:DOWN", "K:LEFT      L:RIGHT", "SPACE:FIRE  C:EXTRA", "P:PAUSE     Q:QUIT"], None, packed=True)
kmare = basic(os.path.join(here, "kmare/kmare.asm"), "KMARE FOR THE LCD OF THE HX-20",
              ["KMARE A:UP  Z:DOWN", "K:LEFT      L:RIGHT", "SPACE:SHOOT", "P:PAUSE     Q:QUIT"], None, packed=True)
skoot = basic(os.path.join(here, "skoot/skoot.asm"), "SKOOT FOR THE LCD OF THE HX-20",
              ["SKOOT A:UP  Z:DOWN", "K:LEFT      L:RIGHT", "SPACE:BREAK A BLOCK", "P:PAUSE C:DIE Q:END"], None, packed=True)
disk(os.path.join(out, "games.img"), {
    "TETRIS.BAS": basic(tetris, title, ["TETRIS     A:TURN"] + keys, "1,0", GFX=0),
    "TETRISG.BAS": basic(tetris, title + ", COLOUR GRAPHICS", ["A:TURN   C:COLOURS"] + keys, "0,1", GFX=1),
    "PACMAN.BAS": basic(os.path.join(here, "pacman/pacman.asm"), "PACMAN FOR THE HX-20 WITH ITS EXTERNAL DISPLAY",
                        ["A:UP     C:COLOURS"] + pac, "0,1"),
    "PACLCD.BAS": paclcd,
    "RALLY.BAS": rally,
    "ROADY.BAS": roady,
    "NOVA.BAS": nova,
    "KMARE.BAS": kmare,
    "SKOOT.BAS": skoot,
})
for name, text in ("PACLCD", paclcd), ("RALLY", rally), ("ROADY", roady), ("NOVA", nova), ("KMARE", kmare), ("SKOOT", skoot):
    with open(os.path.join(out, name.lower() + ".wav"), "wb") as f:
        f.write(make_tape.wav(make_tape.segments(name, make_tape.program(text))))
