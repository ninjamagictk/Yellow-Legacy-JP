"""名前データ（ポケモン・技・道具・タイプ・トレーナー・地名）を日本語に置き換える。
英語のまま残っている名前だけを置き換えるので、何度実行しても問題ない。
使い方: リポジトリのトップで python tools/jp/translate_names.py
"""
import re, sys, os
sys.path.insert(0, os.path.dirname(__file__))
from names_ja import POKEMON, MOVES, ITEMS, TYPES, TRAINERS, MAPS

JA = re.compile(r'[ぁ-んァ-ヶー？！]')
missing = []

def sub_file(path, pattern, fn):
    t = open(path, encoding='utf-8').read()
    t2 = re.sub(pattern, fn, t, flags=re.M)
    open(path, 'w', encoding='utf-8').write(t2)

def lookup(table, name, where):
    if JA.search(name) or name not in table:
        if not JA.search(name):
            missing.append(f'{where}: {name}')
        return None
    return table[name]

# ポケモン名: 10バイト固定長（足りない分は @ で埋める）
def mon(m):
    eng = m.group(2).rstrip('@')
    ja = lookup(POKEMON, eng, 'pokemon')
    if ja is None:
        return m.group(0)
    assert len(ja) <= 10, ja
    return f'{m.group(1)}"{ja}{"@" * (10 - len(ja))}"'
sub_file('data/pokemon/names.asm', r'^(\tdb )"([^"]*)"', mon)

def li(table, kind):
    def f(m):
        ja = lookup(table, m.group(2), kind)
        return m.group(0) if ja is None else f'{m.group(1)}"{ja}"'
    return f
sub_file('data/moves/names.asm', r'^(\tli )"([^"]*)"', li(MOVES, 'move'))
sub_file('data/items/names.asm', r'^(\tli )"([^"]*)"', li(ITEMS, 'item'))
sub_file('data/trainers/names.asm', r'^(\tli )"([^"]*)"', li(TRAINERS, 'trainer'))

def db_at(table, kind):
    def f(m):
        ja = lookup(table, m.group(2), kind)
        return m.group(0) if ja is None else f'{m.group(1)}"{ja}@"'
    return f
sub_file('data/types/names.asm', r'^(\.\w+:\s+db )"([^"@]*)@"', db_at(TYPES, 'type'))
sub_file('data/maps/names.asm', r'^(\w+Name:\s+db )"([^"@]*)@"', db_at(MAPS, 'map'))

if missing:
    print('対応表にない名前:')
    print('\n'.join(missing))
