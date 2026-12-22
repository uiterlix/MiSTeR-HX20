"""Machine code for the HX-20 as a BASIC program, for ../make.py.

The program carries the code as hex digits in DATA lines; loader.asm turns
them into bytes at $0A40. Memory: the code, its tables, the loader, BASIC.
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


def basic(source, title, keys, screen, **defines):
    """The BASIC program, as text.

    keys: four lines for the LCD. screen: for the external display; None if the
    program uses the LCD itself.
    """
    code, sym = build(source, **defines)
    load, lsym = build(os.path.join(here, "loader.asm"), LOADER=(sym["memend"] + 15) & ~15)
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
        '140 SCREEN 0,0:END',
        '150 SCREEN 0,0:CLS:PRINT "NO EXTERNAL DISPLAY":END',
    ]
    if screen is None:              # the cursor off, and on again
        b = [r for r in b if r.split()[0] not in ("100", "110", "120", "140", "150")]
        b += ["120 CLS:LOCATE 0,0,0:EXEC &H0A40", "140 CLS:LOCATE 0,0,1:END"]
        b.sort(key=lambda r: int(r.split()[0]))
    n = 200
    for i in range(0, len(load), 20):
        b.append("%d DATA %s" % (n, ",".join(map(str, load[i:i + 20]))))
        n += 10
    for i in range(0, len(code), 100):
        b.append("%d DATA %s" % (n, code[i:i + 100].hex().upper()))
        n += 10
    b.append("%d DATA *" % n)
    if max(map(len, b)) > 250:
        raise SystemExit("line too long")
    print("%d bytes of machine code, BASIC from $%04X" % (len(code), memset))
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
