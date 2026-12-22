#!/usr/bin/env python3
"""Makes the TF-20's two files for the core from the downloads on
https://electrickery.nl/comp/tf20/ and checks them.

usage: tf20_files.py TFX.zip HX20BOOT.zip [OUTPUT DIRECTORY]

boot3.rom        the boot ROM, from the Intel HEX file in TFX.zip
tf20_system.img  the system disk, from the IMD image in hx20boot.zip
"""
import os
import sys
import zipfile
import zlib


def member(path, ending):
    with zipfile.ZipFile(path) as z:
        for name in z.namelist():
            if name.lower().endswith(ending):
                return z.read(name)
    raise SystemExit("%s: no %s file in it" % (path, ending))


def from_hex(text):
    rom = bytearray(b"\xFF" * 2048)
    for line in text.decode("ascii").split():
        rec = bytes.fromhex(line[1:])
        if line[0] != ":" or sum(rec) & 255 or len(rec) != rec[0] + 5:
            raise SystemExit("damaged HEX file")
        at = rec[1] << 8 | rec[2]
        if rec[3] == 0:
            if at + rec[0] > len(rom):
                raise SystemExit("HEX file: more than 2 KB")
            rom[at:at + rec[0]] = rec[4:-1]
    return bytes(rom)


def from_imd(d):
    """40 cylinders x 2 heads x 16 sectors x 256 bytes; what is missing is $E5."""
    img = bytearray(b"\xE5" * 327680)
    p = d.index(b"\x1A") + 1
    while p < len(d):
        _, cyl, head, count, size = d[p:p + 5]
        p += 5
        numbers = d[p:p + count]
        p += count
        if head & 0xC0:                 # tables of cylinders and heads: not needed
            p += count * ((head >> 7) + (head >> 6 & 1))
        length = 128 << size
        for n in numbers:
            kind = d[p]
            p += 1
            if kind == 0:
                continue
            if kind & 1:
                data, p = d[p:p + length], p + length
            else:
                data, p = d[p:p + 1] * length, p + 1
            if length == 256 and cyl < 40 and 1 <= n <= 16:
                at = ((cyl * 2 + (head & 1)) * 16 + n - 1) * 256
                img[at:at + 256] = data
    return bytes(img)


def main():
    if len(sys.argv) not in (3, 4):
        raise SystemExit(__doc__)
    out = sys.argv[3] if len(sys.argv) > 3 else "."
    ok = True
    for name, data, crc in (("boot3.rom", from_hex(member(sys.argv[1], ".hex")), 0xAF34F084),
                            ("tf20_system.img", from_imd(member(sys.argv[2], ".imd")), 0x96CC256D)):
        good = zlib.crc32(data) == crc
        ok &= good
        if good:
            with open(os.path.join(out, name), "xb") as f:
                f.write(data)
        print("%-16s CRC-32 %08X, %s" % (name, zlib.crc32(data), "good" if good else "expected %08X: not written" % crc))
    raise SystemExit(not ok)


if __name__ == "__main__":
    main()
