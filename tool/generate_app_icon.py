"""Draws the Notice 101 app icon and writes every platform size.

A white notice card with an unread dot, in the brief's palette. Run from the
repo root:  python tool/generate_app_icon.py   (needs Pillow)
"""

from pathlib import Path

from PIL import Image, ImageDraw

BRAND = (8, 145, 178)  # #0891B2
BRAND_SOFT = (230, 246, 250)  # #E6F6FA
INK = (15, 37, 48)  # #0F2530
CORAL = (229, 72, 77)  # #E5484D
MUTED = (157, 179, 189)
FAINT = (201, 214, 220)

SUPERSAMPLE = 4
ROOT = Path(__file__).resolve().parent.parent


def draw_icon(size, *, scale=1.0, background=True, corner=0.0):
    """Renders the icon at `size` px. `scale` shrinks the artwork (adaptive
    icons need a safe zone); `corner` rounds the background (0 = square)."""
    big = 1024 * SUPERSAMPLE
    img = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)

    if background:
        d.rounded_rectangle(
            (0, 0, big - 1, big - 1), radius=corner * big, fill=BRAND + (255,)
        )

    def u(v):  # 1024-unit design space → canvas, scaled about the centre
        return (512 + (v - 512) * scale) * SUPERSAMPLE

    def box(x0, y0, x1, y1):
        return (u(x0), u(y0), u(x1), u(y1))

    def r(v):
        return v * scale * SUPERSAMPLE

    # Back card: a second notice peeking out above the first.
    d.rounded_rectangle(
        box(292, 282, 732, 452), radius=r(56), fill=BRAND_SOFT + (140,)
    )
    # Front card.
    x0, y0, x1, y1 = 232, 352, 792, 752
    d.rounded_rectangle(box(x0, y0, x1, y1), radius=r(64), fill=(255, 255, 255, 255))

    # Category tile and the title + meta lines beside it.
    d.rounded_rectangle(
        box(x0 + 56, y0 + 56, x0 + 176, y0 + 176), radius=r(30), fill=BRAND_SOFT + (255,)
    )
    d.ellipse(box(x0 + 96, y0 + 96, x0 + 136, y0 + 136), fill=BRAND + (255,))
    d.rounded_rectangle(
        box(x0 + 216, y0 + 70, x1 - 110, y0 + 110), radius=r(20), fill=INK + (255,)
    )
    d.rounded_rectangle(
        box(x0 + 216, y0 + 132, x1 - 200, y0 + 160), radius=r(14), fill=MUTED + (255,)
    )
    # Body text lines: the notice opened in place.
    d.rounded_rectangle(
        box(x0 + 56, y0 + 232, x1 - 56, y0 + 260), radius=r(14), fill=FAINT + (255,)
    )
    d.rounded_rectangle(
        box(x0 + 56, y0 + 296, x1 - 176, y0 + 324), radius=r(14), fill=FAINT + (255,)
    )

    # Unread dot on the corner, ringed in brand teal to lift it off the card.
    cx, cy, dot, ring = x1 - 16, y0 + 16, 58, 20
    d.ellipse(box(cx - dot - ring, cy - dot - ring, cx + dot + ring, cy + dot + ring),
              fill=BRAND + (255,))
    d.ellipse(box(cx - dot, cy - dot, cx + dot, cy + dot), fill=CORAL + (255,))

    return img.resize((size, size), Image.LANCZOS)


def save(img, path, *, opaque=False):
    path = ROOT / path
    path.parent.mkdir(parents=True, exist_ok=True)
    if opaque:  # iOS rejects icons with an alpha channel.
        img = img.convert("RGB")
    img.save(path, optimize=True)


def main():
    # Master artwork, kept in the repo as the source of truth.
    save(draw_icon(1024), "assets/icon/app_icon.png", opaque=True)

    # Android: legacy icons (API < 26) and the adaptive foreground layer.
    densities = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
    res = "android/app/src/main/res"
    for name, k in densities.items():
        save(draw_icon(round(48 * k), corner=0.22), f"{res}/mipmap-{name}/ic_launcher.png")
        save(
            draw_icon(round(108 * k), scale=0.78, background=False),
            f"{res}/mipmap-{name}/ic_launcher_foreground.png",
        )

    # iOS: every size Contents.json lists; iOS applies its own rounding.
    ios = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    for points, factors in {
        20: (1, 2, 3), 29: (1, 2, 3), 40: (1, 2, 3), 60: (2, 3),
        76: (1, 2), 83.5: (2,), 1024: (1,),
    }.items():
        for f in factors:
            label = f"{points:g}x{points:g}"
            save(draw_icon(round(points * f)), f"{ios}/Icon-App-{label}@{f}x.png", opaque=True)

    # Web: favicon, PWA icons, and maskable icons with a safe zone.
    save(draw_icon(32, corner=0.22), "web/favicon.png")
    for s in (192, 512):
        save(draw_icon(s, corner=0.22), f"web/icons/Icon-{s}.png")
        save(draw_icon(s, scale=0.8), f"web/icons/Icon-maskable-{s}.png", opaque=True)


if __name__ == "__main__":
    main()
