#!/usr/bin/env python3
"""Compose the preliminary RVR identity sheet from the branded SVG renders."""

from __future__ import annotations

import os
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

BASE = str(Path(__file__).resolve().parent.parent / "assets" / "branding")
FONTS = os.environ.get("RVR_FONT_DIR", "/usr/share/fonts/opentype/inter")

INK = (250, 250, 250)
MUTED = (158, 158, 158)
FAINT = (110, 110, 110)
RULE = (46, 46, 46)
GROUND = (10, 10, 10)

W, H = 1600, 1040


def font(name: str, size: int) -> ImageFont.FreeTypeFont:
    return ImageFont.truetype(f"{FONTS}/{name}", size)


def tracked(draw: ImageDraw.ImageDraw, xy, text, fnt, fill, tracking: float) -> None:
    x, y = xy
    for ch in text:
        draw.text((x, y), ch, font=fnt, fill=fill)
        x += draw.textlength(ch, font=fnt) + tracking


def main() -> None:
    canvas = Image.new("RGB", (W, H), GROUND)
    banner = Image.open(f"{BASE}/rvr-banner-dark.png").convert("RGB")
    canvas.paste(banner, (0, 0))
    draw = ImageDraw.Draw(canvas)

    rule_font = font("Inter-Medium.otf", 11)
    body_font = font("Inter-Regular.otf", 12)
    mono_font = font("Inter-Regular.otf", 11)

    def hline(y: int, x0: int = 96, x1: int = W - 96) -> None:
        draw.line([(x0, y), (x1, y)], fill=RULE, width=1)

    # Section 1 — core marks
    hline(452)
    tracked(draw, (96, 486), "MARK", rule_font, MUTED, 3.4)
    tracked(draw, (300, 486), "TILE", rule_font, MUTED, 3.4)
    tracked(draw, (560, 486), "LOCKUP", rule_font, MUTED, 3.4)
    tracked(draw, (1120, 486), "PRINCIPLE", rule_font, MUTED, 3.4)

    mark = Image.open(f"{BASE}/rvr-mark-inverse.png").convert("RGBA").resize((160, 160))
    canvas.paste(mark, (96, 520), mark)

    draw.rounded_rectangle([(288, 508), (472, 692)], radius=12, fill=(20, 20, 20))
    tile = Image.open(f"{BASE}/rvr-mark-tile.png").convert("RGBA").resize((160, 160), Image.LANCZOS)
    canvas.paste(tile, (300, 520), tile)

    lockup = Image.open(f"{BASE}/rvr-lockup-inverse.png").convert("RGB")
    lockup = lockup.resize((int(640 * 0.72), int(150 * 0.72)), Image.LANCZOS)
    canvas.paste(lockup, (560, 556))

    # Right column — the double reading of the mark
    draw.text((1120, 524), "Three streams, one line.", font=font("Inter-Light.otf", 26), fill=INK)
    draw.text(
        (1120, 566),
        "Many modalities, one representation —\nand a river delta, for BlackRiver.\n\n"
        "Monoline. One colour. No gradient,\nno glow, no circuitry, no robotics.",
        font=font("Inter-Regular.otf", 15),
        fill=MUTED,
        spacing=7,
    )

    # Section 2 — palette and type
    hline(760)
    tracked(draw, (96, 794), "PALETTE", rule_font, MUTED, 3.4)
    tracked(draw, (920, 794), "TYPOGRAPHY", rule_font, MUTED, 3.4)

    swatches = [
        ("#FAFAFA", (250, 250, 250), "INK"),
        ("#0A0A0A", (10, 10, 10), "GROUND"),
        ("#9E9E9E", (158, 158, 158), "MUTED"),
        ("#6E6E6E", (110, 110, 110), "FAINT"),
        ("#2E2E2E", (46, 46, 46), "RULE"),
    ]
    x = 96
    for hexcode, rgb, name in swatches:
        draw.rectangle([(x, 828), (x + 132, 884)], fill=rgb, outline=RULE, width=1)
        tracked(draw, (x, 898), name, body_font, MUTED, 2.2)
        draw.text((x, 918), hexcode, font=mono_font, fill=FAINT)
        x += 150

    draw.text((918, 824), "Inter", font=font("Inter-Light.otf", 56), fill=INK)
    draw.text((920, 900), "Inter Display · Light 300 / Regular 400 / Bold 700", font=body_font, fill=MUTED)
    draw.text((920, 922), "Wide tracking on wordmark and descriptors; sentence-case tagline.",
              font=body_font, fill=FAINT)

    # Footer
    hline(966)
    tracked(draw, (96, 992), "BLACKRIVER RVR   ·   PRELIMINARY IDENTITY   ·   FOUNDING RESEARCH PHASE",
            font("Inter-Regular.otf", 10), FAINT, 2.6)

    canvas.save(f"{BASE}/rvr-identity-sheet.png", optimize=True)
    print(f"wrote {BASE}/rvr-identity-sheet.png ({canvas.size[0]}x{canvas.size[1]})")


if __name__ == "__main__":
    main()
