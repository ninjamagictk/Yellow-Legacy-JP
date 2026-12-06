"""美咲ゴシックから日本語フォント画像 (gfx/font/font.png) を生成する。
使い方: python make_font.py <misaki_gothic.ttf> <font.png> <プレビューpng> <font_extra.png>
"""
import sys
from PIL import Image, ImageDraw, ImageFont

# $80-$FF に置く文字（日本語版初代の配置に準拠）
KATA = "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフホマミムメモヤユヨラルレロワヲンッャュョィ"
HIRA = "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょ"
REST = "ー゜゛？！。ァゥェ▷▶▼♂円×．／ォ♀0123456789"
CHARS = KATA + HIRA + REST
assert len(CHARS) == 128, len(CHARS)

# 美咲フォントにない／ゲーム固有の記号は手描き (8x8, '#'=黒)
CUSTOM = {
 "▷": ["........", "#.......", "##......", "#.#.....", "#..#....", "#.#.....", "##......", "#......."],
 "▶": ["........", "#.......", "##......", "###.....", "####....", "###.....", "##......", "#......."],
 "▼": ["........", "#######.", ".#####..", "..###...", "...#....", "........", "........", "........"],
 # 濁点・半濁点は文字の1マス上に置かれるので、マスの下端・右寄りに描く
 "゜": ["........", "........", "........", "........", "........", ".....##.", "....#..#", ".....##."],
 "゛": ["........", "........", "........", "........", "........", "....#.#.", ".....#.#", "........"],
}

def glyph(font, ch):
    if ch in CUSTOM:
        img = Image.new("1", (8, 8), 1)
        for y, row in enumerate(CUSTOM[ch]):
            for x, c in enumerate(row):
                if c == "#": img.putpixel((x, y), 0)
        return img
    img = Image.new("1", (8, 8), 1)
    d = ImageDraw.Draw(img)
    d.fontmode = "1"
    # 数字は全角を使う（半角は細すぎる）
    src = chr(ord(ch) + 0xFEE0) if ch.isdigit() else ch
    d.text((0, 0), src, font=font, fill=0)
    return img

def main():
    ttf, out = sys.argv[1], sys.argv[2]
    font = ImageFont.truetype(ttf, 8)
    sheet = Image.new("L", (128, 64), 255)
    for i, ch in enumerate(CHARS):
        sheet.paste(glyph(font, ch).convert("L"), ((i % 16) * 8, (i // 16) * 8))
    sheet.save(out)
    if len(sys.argv) > 3:
        sheet.resize((128 * 4, 64 * 4), Image.NEAREST).save(sys.argv[3])

main()

# ---- 補助フォント (gfx/font/font_extra.png, $60-$7F) の $70-$73 を 「」『』 に差し替える
BRACKETS = {
 0x70: ["..####..", "..#.....", "..#.....", "..#.....", "..#.....", "........", "........", "........"],  # 「
 0x71: ["........", "........", "........", ".....#..", ".....#..", ".....#..", ".....#..", "..####.."],  # 」
 0x72: [".#####..", ".#......", ".#.##...", ".#.#....", ".#.#....", ".#......", "........", "........"],  # 『
 0x73: ["........", "........", "......#.", "....#.#.", "....#.#.", "..##..#.", "......#.", "..#####."],  # 』
}

def patch_extra(path):
    im = Image.open(path).convert("L")
    for code, rows in BRACKETS.items():
        i = code - 0x60
        ox, oy = (i % 16) * 8, (i // 16) * 8
        for y, row in enumerate(rows):
            for x, c in enumerate(row):
                im.putpixel((ox + x, oy + y), 0 if c == "#" else 255)
    im.save(path)

if len(sys.argv) > 4:
    patch_extra(sys.argv[4])
