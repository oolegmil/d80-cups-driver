#!/usr/bin/env python3
import sys
from PIL import Image

STRIPE_HEIGHT = 24   # реда
FEED_LINES = 10

def gsv0(img):
    w, h = img.size
    bpr = (w + 7) // 8

    # PBM: 1 = black, GS v 0 иска 1 = black → инвертираме
    data = bytes(b ^ 0xFF for b in img.tobytes())

    out = bytearray()
    out += b"\x1d\x76\x30\x01"  # GS v 0 normal
    out += bytes([
        bpr & 0xFF,
        (bpr >> 8) & 0xFF,
        h & 0xFF,
        (h >> 8) & 0xFF
    ])
    out += data
    return out


def main():
    if len(sys.argv) != 2:
        print("Usage: pbm_to_d80.py file.pbm", file=sys.stderr)
        sys.exit(1)

    img = Image.open(sys.argv[1]).convert("1")
    W, H = img.size

    out = bytearray()
    out += b"\x1b@"  # init

    for y in range(0, H, STRIPE_HEIGHT):
        band = img.crop((0, y, W, min(y + STRIPE_HEIGHT, H)))

        # reset X
        out += b"\x1d\x4c\x00\x00"
        out += b"\x1b\x24\x00\x00"

        out += gsv0(band)

    out += b"\x1b\x64" + bytes([FEED_LINES])
    sys.stdout.buffer.write(out)


if __name__ == "__main__":
    main()
