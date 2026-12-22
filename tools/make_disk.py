#!/usr/bin/env python3
"""Make or list a floppy disk image for the TF-20 (the core's "Floppy A:/B:").

usage: make_disk.py IMAGE [FILE ...]     new data disk with these files
       make_disk.py --list IMAGE         what is on it

The image is the plain contents of the disk: 40 cylinders x 2 heads x 16
sectors x 256 bytes. Cylinders 0-3 are for the system (empty here: the disk
does not boot, use it in drive B:), then follow the directory and the files,
in 2 KB blocks as TFDOS (CP/M) has them.
"""
import argparse
import os

SIZE, BASE, BLOCK, ENTRIES = 40 * 2 * 16 * 256, 4 * 8192, 2048, 64


def make(files):
    img = bytearray(b"\xE5" * SIZE)
    block, entry = 1, 0
    for path in files:
        stem, ext = os.path.splitext(os.path.basename(path).upper())
        if not 1 <= len(stem) <= 8 or len(ext) > 4:
            raise SystemExit(path + ": the name must fit 8.3")
        data = open(path, "rb").read()
        data += b"\x1A" * (-len(data) % 128)
        recs = len(data) // 128
        for ext_no in range(0, max(1, (recs + 255) // 256)):
            part = data[ext_no * 32768:(ext_no + 1) * 32768]
            n = len(part) // 128
            ex, rc = (ext_no * 2 + 1, n - 128) if n > 128 else (ext_no * 2, n)
            blocks = range(block, block + (len(part) + BLOCK - 1) // BLOCK)
            block = blocks.stop
            if BASE + block * BLOCK > SIZE or entry == ENTRIES:
                raise SystemExit("the disk is full")
            img[BASE + 32 * entry:BASE + 32 * entry + 32] = (
                b"\0" + stem.ljust(8).encode() + ext[1:].ljust(3).encode() + bytes([ex, 0, 0, rc])
                + bytes(blocks).ljust(16, b"\0"))
            entry += 1
            img[BASE + blocks.start * BLOCK:BASE + blocks.start * BLOCK + len(part)] = part
    return bytes(img)


def listing(img):
    if len(img) < SIZE:
        raise SystemExit("not a TF-20 disk image: %d bytes, not %d" % (len(img), SIZE))
    total = {}
    for e in range(ENTRIES):
        d = img[BASE + 32 * e:BASE + 32 * e + 32]
        if d[0] == 0:
            name = bytes(c & 0x7F for c in d[1:12]).decode("latin-1")
            total[name] = total.get(name, 0) + (d[12] & 1) * 128 + d[15]
    for name, recs in total.items():
        print("%s.%s %7d bytes" % (name[:8], name[8:], recs * 128))


ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
ap.add_argument("--list", action="store_true")
ap.add_argument("image")
ap.add_argument("files", nargs="*")
a = ap.parse_args()
if a.list:
    listing(open(a.image, "rb").read())
else:
    open(a.image, "wb").write(make(a.files))
    listing(open(a.image, "rb").read())
