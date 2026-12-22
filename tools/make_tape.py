#!/usr/bin/env python3
"""Makes a cassette (WAV) from a BASIC program, as the HX-20's SAVE does.

usage: make_tape.py PROGRAM.BAS TAPE.WAV        the program, as text
       make_tape.py --check TAPE.WAV            tests every block of a tape

A block is on the tape twice: 119 ones and as many zeros to synchronise, $FF,
$AA, the type (H header, D data, E end), number and copy, 80 or 256 bytes, a
CRC, $AA, $00, and ones. A byte has its low bit first and a one behind it; a one
is a period of 1.02 ms, a zero of 0.51 ms. Only the BASIC words in WORDS are
known: those of this repository's games.
"""
import argparse
import os
import re
import wave

RATE, CLOCK = 22050, 614400
ZERO, ONE, GAP, LONG = 312, 626, 2852, 3340     # periods, in cycles of the HX-20
START = 0x0A4C                                  # where BASIC says the text begins
WORDS = {"END": b"\x80", "FOR": b"\x81", "NEXT": b"\x82", "DATA": b"\x83", "READ": b"\x85", "GOTO": b"\x87\xD0",
         "IF": b"\x89", "REM": b"\x8C", "ON": b"\x98", "ERROR": b"\x9C", "POKE": b"\xA1", "PRINT": b"\xA2",
         "LOCATE": b"\xBD", "CLS": b"\xBE", "WIDTH": b"\xC0", "EXEC": b"\xC4", "SCREEN": b"\xC7", "MEMSET": b"\xCD",
         "TO": b"\xD0", "THEN": b"\xDA", "+": b"\xDD", "-": b"\xDE", "*": b"\xDF", "/": b"\xE0", ">": b"\xE9",
         "=": b"\xEA", "<": b"\xEB", "INT": b"\xFF\x81", "PEEK": b"\xFF\x8C", "VARPTR": b"\xFF\x9F",
         "INKEY$": b"\xFF\xA5"}


def tokens(text):
    out = b""
    for part in re.findall(r'"[^"]*"?|REM.*|DATA.*|&H[0-9A-F]+|[A-Z]+\$?|.', text):
        if part[0] != '"' and part[:3] == "REM" or part[:4] == "DATA":
            n = 3 if part[0] == "R" else 4
            out += WORDS[part[:n]] + part[n:].encode()
        elif part in WORDS:
            out += WORDS[part]
        elif len(part.rstrip("$")) > 2 and part[0] not in '"&':
            raise SystemExit("unknown word " + part)
        else:
            out += part.encode()
    return out


def program(text):
    """The program as BASIC saves it: $FF, length, the lines, 0, 0. $1B is sent
    twice, for $1B $1A is the end."""
    at, lines = START, b""
    for line in text.split("\n"):
        line = line.rstrip("\r\x1a")
        if line:
            number, rest = line.split(" ", 1)
            body = int(number).to_bytes(2, "big") + tokens(rest) + b"\0"
            at += 2 + len(body)
            lines += at.to_bytes(2, "big") + body
    lines += b"\0\0"
    return (b"\xFF" + len(lines).to_bytes(2, "big") + lines).replace(b"\x1B", b"\x1B\x1B") + b"\x1B\x1A"


def crc(data):
    c = 0
    for x in data:
        c ^= x
        for _ in range(8):
            c = c >> 1 ^ 0x8408 if c & 1 else c >> 1
    return c.to_bytes(2, "little")


def bits(data):
    return "".join(format(x, "08b")[::-1] + "1" for x in data)


def segments(name, prog, when="122226120000"):
    """The tape's bits; between the segments is a pause of one long period."""
    label = name.ljust(8).encode() + b" " * 3
    label += b"\0\0\0\0\0" + b"2S  256     " + when.encode() + b" " * 6 + b"  HX-20   "
    blocks = []
    for i in range(0, len(prog), 256):
        d = prog[i:i + 256]
        blocks.append(d + blocks[-1][len(d):] if blocks else d.ljust(256, b"\0"))
    seg = []
    for n, d in enumerate([None] + blocks + [None]):
        for copy in 0, 1:
            kind = "D" if d else "E" if n else "H"
            data = d or ((b"EOF " if n else b"HDR1") + label).ljust(76) + bytes(4)
            data = kind.encode() + n.to_bytes(2, "big") + bytes([copy]) + data
            first = {"H0": 4998, "E0": 999}.get(kind + str(copy), 119)
            last = {"H1": 1000, "E1": 5000}.get(kind + str(copy), 120)
            seg.append("1" * first + "0" * 80 + "1" + bits(b"\xFF\xAA" + data + crc(data) + b"\xAA\0") + "1" * last)
    return seg


def wav(seg):
    out, t = bytearray(b"\x80" * (RATE // 2)), 0.0
    base = len(out)
    for i, s in enumerate(seg):
        for p in [ONE if b == "1" else ZERO for b in s] + [LONG if i == 1 else GAP]:
            for level, cycles in ((255, p / 2), (0, p / 2)):
                t += cycles * RATE / CLOCK
                out += bytes([level]) * (base + round(t) - len(out))
    out += b"\x80" * RATE
    n = len(out)
    return (b"RIFF" + (36 + n).to_bytes(4, "little") + b"WAVEfmt \x10\0\0\0\x01\0\x01\0" + RATE.to_bytes(4, "little") * 2
            + b"\x01\0\x08\0data" + n.to_bytes(4, "little") + out)


def read(path):
    """The bits of a tape made by this program or recorded by the core, in segments."""
    with wave.open(path) as w:
        if w.getsampwidth() != 1 or w.getnchannels() != 1:
            raise SystemExit(path + ": only 8-bit mono tapes")
        cell, d = w.getframerate() * ZERO / CLOCK, w.readframes(w.getnframes())
    up = [i for i in range(1, len(d)) if d[i] > 128 >= d[i - 1]]
    per = [b - a for a, b in zip(up, up[1:])]
    return "".join("|" if p > 4.5 * cell else "1" if p > 1.5 * cell else "0" for p in per).split("|")


def check(path):
    good, bad = {}, []
    for s in read(path):
        k = s.find("0" * 40 + "1" + bits(b"\xFF\xAA"))
        if k < 0:
            continue
        s = s[k + 59:]
        b = bytes(int(s[i:i + 8][::-1], 2) for i in range(0, len(s) - 8, 9))
        n = 4 + (256 if b[:1] == b"D" else 80)
        ok = len(b) >= n + 2 and crc(b[:n]) == b[n:n + 2]
        good.setdefault(int.from_bytes(b[1:3], "big"), []).append(ok)
        if not ok:
            bad.append((int.from_bytes(b[1:3], "big"), b[3]))
    if bad:
        print("%s: %d blocks; damaged (block, copy): %s" % (path, len(good), bad))
    elif len(good) < 3 or sorted(good) != list(range(len(good))) or any(len(v) != 2 for v in good.values()):
        print("%s: %d blocks, not a complete tape of one file" % (path, len(good)))
    else:
        print("%s: %d blocks, both copies of all are good" % (path, len(good)))
        return True
    return False


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true")
    ap.add_argument("files", nargs="+")
    a = ap.parse_args()
    if a.check:
        raise SystemExit(not all([check(f) for f in a.files]))
    source, tape = a.files
    name = os.path.splitext(os.path.basename(source))[0].upper()
    with open(tape, "wb") as f:
        f.write(wav(segments(name, program(open(source, newline="").read()))))
    raise SystemExit(not check(tape))


if __name__ == "__main__":
    main()
