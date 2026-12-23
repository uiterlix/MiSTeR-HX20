"""The letters and digits of the LCD games, and helpers for their tables.py."""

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


def fontdata():
    """0-9 and A-Z, three columns each."""
    glyphs = [r.split() for r in FONT.strip().split("\n")]
    return [b for i in range(36) for b in columns([r[i] for r in glyphs])]
