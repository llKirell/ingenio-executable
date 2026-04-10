from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


def main() -> None:
    root = Path(__file__).resolve().parent
    assets = root / "assets"
    assets.mkdir(parents=True, exist_ok=True)
    output_path = assets / "ingenio_dinet.ico"

    size = 256
    image = Image.new("RGBA", (size, size), (14, 53, 88, 255))
    draw = ImageDraw.Draw(image)

    for y in range(size):
        ratio = y / max(size - 1, 1)
        color = (
            int(16 + (24 - 16) * ratio),
            int(42 + (169 - 42) * ratio),
            int(67 + (153 - 67) * ratio),
            255,
        )
        draw.line([(0, y), (size, y)], fill=color)

    draw.rounded_rectangle((18, 18, size - 18, size - 18), radius=52, outline=(255, 255, 255, 58), width=3)
    draw.rounded_rectangle((34, 34, size - 34, size - 34), radius=42, fill=(255, 255, 255, 18))

    try:
        font = ImageFont.truetype("arialbd.ttf", 118)
        sub_font = ImageFont.truetype("arial.ttf", 30)
    except OSError:
        font = ImageFont.load_default()
        sub_font = ImageFont.load_default()

    title = "IN"
    subtitle = "DINET"

    title_box = draw.textbbox((0, 0), title, font=font)
    title_width = title_box[2] - title_box[0]
    title_height = title_box[3] - title_box[1]
    title_x = (size - title_width) / 2
    title_y = 56
    draw.text((title_x, title_y), title, font=font, fill=(255, 255, 255, 255))

    subtitle_box = draw.textbbox((0, 0), subtitle, font=sub_font)
    subtitle_width = subtitle_box[2] - subtitle_box[0]
    subtitle_x = (size - subtitle_width) / 2
    draw.text((subtitle_x, 178), subtitle, font=sub_font, fill=(225, 244, 255, 235))

    image.save(output_path, format="ICO", sizes=[(256, 256), (128, 128), (64, 64), (48, 48), (32, 32), (16, 16)])


if __name__ == "__main__":
    main()
