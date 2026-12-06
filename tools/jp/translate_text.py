"""ラベル単位で文章を置き換える。

使い方: python tools/jp/translate_text.py tools/jp/texts/battle.txt [...]

訳文ファイルの書式:
    @@ data/text/text_2.asm        ← 以降のラベルが入っているファイル
    _WildMonAppearedText::         ← ラベルの行（そのまま）
        text "あっ！　やせいの@"      ← ラベルの次から、空行までを置き換える
        ...
    （次のラベルまでが本文。本文の行は字下げする）
ラベルの次の行から、次のラベル（行頭から始まる行）の手前までを、まるごと訳文に入れ替える
（末尾の空行は残す）。
すでに同じ内容なら何もしないので、何度実行してもよい。
"""
import re, sys, os

ROOT = os.path.join(os.path.dirname(__file__), '..', '..')

def parse(path):
    jobs = []  # (file, label, body)
    cur = None
    label, body = None, []
    def flush():
        if label:
            while body and not body[-1].strip():
                body.pop()
            jobs.append((cur, label, '\n'.join(body)))
    for l in open(path, encoding='utf-8').read().split('\n'):
        if l.startswith('#'):
            continue
        if l.startswith('@@'):
            flush(); label, body = None, []
            cur = l[2:].strip()
        elif l and not l[0].isspace():
            flush(); label, body = l.strip(), []
        elif label:
            body.append(l)
    flush()
    return jobs

def main():
    files = {}
    changed = 0
    for tf in sys.argv[1:]:
        for f, label, body in parse(tf):
            p = os.path.join(ROOT, f)
            if p not in files:
                files[p] = open(p, encoding='utf-8').read()
            s = files[p]
            m = re.search(r'^' + re.escape(label) + r'\n(.*?)(?=\s*\n(?=\S)|\s*\Z)', s, re.M | re.S)
            if not m:
                print(f'見つからない: {f} {label}'); continue
            if m.group(1) == body:
                continue
            files[p] = s[:m.start(1)] + body + s[m.end(1):]
            changed += 1
    for p, s in files.items():
        open(p, 'w', encoding='utf-8').write(s)
    print(f'{changed} か所を置き換えた')

if __name__ == '__main__':
    main()
