"""会話の窓からはみ出しそうな行と、日本語の行にまじった英字・半角記号をさがす。
（1行18文字まで）

使い方: python tools/jp/check_width.py data/text/text_2.asm ...
名前などの長さは日本語版の最大に合わせて見積もる（ポケモン・人の名前5文字、道具名8文字など）。
"""
import re, sys

LIMIT = 18
SPECIAL = {'<PLAYER>': 5, '<RIVAL>': 5, '<USER>': 9, '<TARGET>': 9, '<PKMN>': 4,
           '<SCROLL>': 0, '<TRAINER>': 5, '<PC>': 4, '<ROCKET>': 6, '<TM>': 5}
RAM = {'wStringBuffer': 8, 'wcd6d': 8, 'wTrainerName': 10}

def width(s):
    n = 0
    for tok in re.findall(r'<[^>]+>|.', s):
        if tok == '@':
            break
        n += SPECIAL.get(tok, 0 if tok.startswith('<') else 1)
    return n

def check(path):
    cur, line_start, label = 0, 0, ''
    for no, raw in enumerate(open(path, encoding='utf-8'), 1):
        l = raw.split(';')[0].rstrip()
        if l and not l[0].isspace():
            label = l; cur = 0; continue
        m = re.match(r'\s*(text|line|cont|para|next)\s+"(.*)"', l)
        if m:
            if m.group(1) != 'text':
                cur = 0
            cur += width(m.group(2))
        elif re.match(r'\s*text_ram\s+(\w+)', l):
            cur += RAM.get(re.match(r'\s*text_ram\s+(\w+)', l).group(1), 5)
        elif re.match(r'\s*text_decimal', l):
            cur += int(l.split(',')[-1])
        elif re.match(r'\s*text_bcd', l):
            cur += 6
        else:
            continue
        if cur > LIMIT and re.search(r'[ぁ-んァ-ヶ]', l):
            print(f'{path}:{no}: {cur}文字 {label} {l.strip()}')
        if m and re.search(r'[ぁ-んァ-ヶ]', m.group(2)) and re.search(r'[A-Za-z:;()\[\]]', re.sub(r'<[^>]+>', '', m.group(2))):
            print(f'{path}:{no}: 英字・半角記号（日本語フォントでは化ける） {label} {l.strip()}')
        if m and re.search(r'[ぁぃぅぇぉ（）Ａ-Ｚ]', m.group(2)):
            print(f'{path}:{no}: フォントにない文字（小さいぁぃぅぇぉ・全角かっこ・全角英字） {label} {l.strip()}')

for p in sys.argv[1:]:
    check(p)
