"""Machine code for the HX-20 as a BASIC program, for ../make.py.

The program carries the code as hex digits in DATA lines; loader.asm turns
them into bytes at $0A40. Memory: the code, its tables, the loader, BASIC.
A longer program is packed, six bits to a character, for unpack.asm.
"""
import os
import subprocess
import sys
import tempfile

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, "../../tools"))
from as6301 import Asm                                              # noqa: E402


def build(path, **defines):
    a = Asm(path, defines)
    return a.run(), a.sym


TOP = 0x6C8F        # where BASIC's memory ends with 32 KB and disk BASIC; $7C9B without


def pack(data):
    """Four characters from ; to z for three bytes."""
    return "".join(chr(59 + (int.from_bytes(data[i:i + 3], "big") >> s & 63)) for i in range(0, len(data), 3) for s in (18, 12, 6, 0))


def basic(source, title, keys, screen, packed=False, **defines):
    """The BASIC program, as text.

    keys: four lines for the LCD. screen: for the external display; None if the
    program uses the LCD itself.
    """
    if len(keys) != 4 or max(map(len, keys)) > 19:  # a 20th character moves to the next line by itself
        raise SystemExit("the keys do not fit the LCD")
    code, sym = build(source, **defines)
    load, lsym = build(os.path.join(here, "unpack.asm" if packed else "loader.asm"), LOADER=(sym["memend"] + 15) & ~15)
    memset = (lsym["desc"] + len(load) + 63) & ~63
    b = [
        '10 REM ' + title,
        '20 MEMSET &H%04X' % memset,
        '30 SCREEN 0,0:WIDTH 20,4:CLS',
        '40 ' + ":".join('PRINT "%s"' % k for k in keys) + ';',
        '50 FOR I=0 TO %d:READ A:POKE &H%04X+I,A:NEXT' % (len(load) - 1, lsym["desc"]),
        '60 READ A$:IF A$="*" THEN 90',
        '70 P=VARPTR(A$):POKE &H%04X,INT(P/256):POKE &H%04X,P-256*INT(P/256)' % (lsym["desc"], lsym["desc"] + 1),
        '80 EXEC &H%04X:GOTO 60' % lsym["hexin"],
        '90 IF PEEK(&H%04X)*256+PEEK(&H%04X)<>%d THEN CLS:PRINT "BAD PROGRAM":END'
        % (lsym["sum"], lsym["sum"] + 1, sum(code) & 0xFFFF),
        '100 ON ERROR GOTO 150',
        '110 SCREEN %s' % screen,
        '120 ON ERROR GOTO 0:EXEC &H0A40',
        '130 IF INKEY$<>"" THEN 130',
        '140 SCREEN 0,0:MEMSET &H0A40:END',       # gives the memory back, for the next program
        '150 SCREEN 0,0:CLS:PRINT "NO EXTERNAL DISPLAY":MEMSET &H0A40:END',
    ]
    if screen is None:              # the cursor off, and on again
        b = [r for r in b if r.split()[0] not in ("100", "110", "120", "140", "150")]
        b += ["120 CLS:LOCATE 0,0,0:EXEC &H0A40", "140 CLS:LOCATE 0,0,1:MEMSET &H0A40:END"]
        b.sort(key=lambda r: int(r.split()[0]))
    n = 200
    for i in range(0, len(load), 20):
        b.append("%d DATA %s" % (n, ",".join(map(str, load[i:i + 20]))))
        n += 10
    if packed:
        code += bytes(-len(code) % 3)
    size = 165 if packed else 100
    for i in range(0, len(code), size):
        b.append("%d DATA %s" % (n, pack(code[i:i + size]) if packed else code[i:i + size].hex().upper()))
        n += 10
    b.append("%d DATA *" % n)
    if max(map(len, b)) > 250:
        raise SystemExit("line too long")
    end = memset + sum(len(r) + 1 for r in b)       # at most: words become shorter
    print("%d bytes of machine code, BASIC from $%04X to $%04X" % (len(code), memset, end))
    if end > TOP - 512:             # for variables, strings and the stack
        raise SystemExit("too long")
    return "\r\n".join(b) + "\r\n"


def disk(image, programs):
    """A floppy disk image with programs = {name: text}."""
    with tempfile.TemporaryDirectory() as tmp:
        files = []
        for name, text in programs.items():
            files.append(os.path.join(tmp, name))
            with open(files[-1], "w", newline="") as f:
                f.write(text)
        subprocess.run([sys.executable, os.path.join(here, "../../tools/make_disk.py"), image, *files], check=True)
