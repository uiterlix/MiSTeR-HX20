#!/usr/bin/env python3
"""Make boot2.rom, the deck picture for the core's HDMI deck view.

The deck view shows a photo of the HX-20's top deck at 1920x1080 and draws
the live LCD into the photo's LCD window: 120x32 dots of 5x5 pixels, a
600x160 area. "On" dots darken the photo's own glass, so the LCD keeps the
colour of the glass in the photo.

    python3 tools/make_deck.py photo.png --crop X0,Y0,X1,Y1 --lcd X,Y boot2.rom

  --crop  the part of the photo that becomes the 1920x1080 picture, in photo
          pixels; it should be 16:9 (it is scaled to fit either way)
  --lcd   top-left corner of the 600x160 LCD dot area in the picture;
          X is rounded down to a multiple of 4
  --preview FILE  also write the picture as a PNG with every LCD dot on,
          to check the fit

Copy boot2.rom to games/HX20/ next to boot0.rom and boot1.rom. Without it
the core shows its plain screen. Needs Pillow (pip install pillow).

File layout (read by rtl/hx20_deck.sv):
  0        1920x1080 RGB565, little-endian, row by row
  4147200  600x160 RGB565: the picture under the LCD dot area
  4339200  "HX20DECK", LCD x (16-bit LE), LCD y (16-bit LE), zero padding
           to 32 bytes
"""
import argparse
import struct
import sys

from PIL import Image

W, H = 1920, 1080
LCD_W, LCD_H, DOT = 600, 160, 5

# 4x4 ordered dither, in 1/16 steps of one RGB565 level
BAYER = [[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]


def to565(img):
    px = img.load()
    out = bytearray(W * H * 2)
    for y in range(H):
        row = BAYER[y & 3]
        o = y * W * 2
        for x in range(W):
            r, g, b = px[x, y]
            d = (row[x & 3] + 0.5) / 16
            r5 = min(31, int(r * 31 / 255 + d))
            g6 = min(63, int(g * 63 / 255 + d))
            b5 = min(31, int(b * 31 / 255 + d))
            v = (r5 << 11) | (g6 << 5) | b5
            out[o] = v & 0xFF
            out[o + 1] = v >> 8
            o += 2
    return out


def shade(v, dark):
    r, g, b = v >> 11, (v >> 5) & 63, v & 31
    rd, gd, bd = r * 9 >> 5, g * 9 >> 5, b * 9 >> 5
    if dark:
        return (rd << 11) | (gd << 5) | bd
    return (((r + rd) >> 1) << 11) | (((g + gd) >> 1) << 5) | ((b + bd) >> 1)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("photo")
    ap.add_argument("out")
    ap.add_argument("--crop", required=True)
    ap.add_argument("--lcd", required=True)
    ap.add_argument("--preview")
    a = ap.parse_args()

    x0, y0, x1, y1 = (float(v) for v in a.crop.split(","))
    lx, ly = (int(v) for v in a.lcd.split(","))
    lx &= ~3
    if not (0 <= lx <= W - LCD_W and 0 <= ly <= H - LCD_H):
        sys.exit("--lcd puts the 600x160 LCD area outside the picture")

    img = Image.open(a.photo).convert("RGB")
    img = img.resize((W, H), Image.LANCZOS, box=(x0, y0, x1, y1))
    fb = to565(img)

    shadow = bytearray()
    for y in range(ly, ly + LCD_H):
        o = (y * W + lx) * 2
        shadow += fb[o:o + LCD_W * 2]

    trailer = b"HX20DECK" + struct.pack("<HH", lx, ly)
    trailer += bytes(32 - len(trailer))
    with open(a.out, "wb") as f:
        f.write(fb)
        f.write(shadow)
        f.write(trailer)
    print(f"{a.out}: {len(fb) + len(shadow) + len(trailer)} bytes, LCD at {lx},{ly}")

    if a.preview:
        pv = bytearray(fb)
        for y in range(LCD_H):
            for x in range(LCD_W):
                o = ((ly + y) * W + lx + x) * 2
                v = pv[o] | pv[o + 1] << 8
                v = shade(v, x % DOT != 4 and y % DOT != 4)
                pv[o], pv[o + 1] = v & 0xFF, v >> 8
        rgb = bytearray()
        for i in range(0, len(pv), 2):
            v = pv[i] | pv[i + 1] << 8
            rgb += bytes(((v >> 11) * 255 // 31, ((v >> 5) & 63) * 255 // 63, (v & 31) * 255 // 31))
        Image.frombytes("RGB", (W, H), bytes(rgb)).save(a.preview)
        print(f"{a.preview}: preview with every LCD dot on")


if __name__ == "__main__":
    main()
