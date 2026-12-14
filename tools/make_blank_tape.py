#!/usr/bin/env python3
"""Create a blank HX-20 cassette image (WAV of silence) to SAVE onto.

MiSTer cores can overwrite a mounted image but cannot make it larger, so
SAVE "CAS1:..." records into a pre-made blank tape mounted in the OSD
"Cassette (CAS1:)" slot.  Several programs fit on one tape, one after the
other, just like a real cassette.

usage: make_blank_tape.py OUT.wav [--minutes 10] [--rate 22050]

The default 22050 Hz 8-bit mono is plenty for the HX-20's 1-2 kHz tape
signal (10 minutes = about 13 MB).  Use --rate 44100 if the recordings
must also load in the hex20 emulator, which only reads 44.1 kHz.
"""
import argparse
import struct


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("out", help="output .wav file")
    ap.add_argument("--minutes", type=float, default=10.0, help="tape length (default 10)")
    ap.add_argument("--rate", type=int, default=22050, help="sample rate in Hz (default 22050)")
    args = ap.parse_args()
    if not (8000 <= args.rate <= 48000):
        ap.error("--rate must be between 8000 and 48000 (the core plays up to 48 kHz)")

    n = int(args.minutes * 60 * args.rate)
    header = b"RIFF" + struct.pack("<I", 36 + n) + b"WAVE"
    header += b"fmt " + struct.pack("<IHHIIHH", 16, 1, 1, args.rate, args.rate, 1, 8)
    header += b"data" + struct.pack("<I", n)
    with open(args.out, "wb") as f:
        f.write(header)
        chunk = b"\x80" * 65536            # 8-bit silence (reads as a low level)
        left = n
        while left:
            k = min(left, len(chunk))
            f.write(chunk[:k])
            left -= k
    print(f"{args.out}: {args.minutes:g} min, {args.rate} Hz 8-bit mono, {44 + n} bytes")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
