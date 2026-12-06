"""メニューなど、プログラム内に直接書かれた短い文字列を日本語に置き換える。
(ファイル, 英語, 日本語) の組を順に置き換える。すでに置き換え済みなら何もしない。
注意: ":" "(" ")" ";" "[" "]" などの半角記号は、日本語フォントではカナの位置になるので使わないこと。
"""
import sys

R = [
 # スタートメニュー
 ('engine/menus/draw_start_menu.asm', 'db "POKéDEX@"', 'db "ずかん@"'),
 # 「つづきから」の情報（値の表示位置に合わせて幅をそろえる）
 ('engine/menus/main_menu.asm', 'db   "PLAYER"\n\tnext "BADGES    "\n\tnext "#DEX    "\n\tnext "TIME@"',
                                'db   "しゅじんこう"\n\tnext "バッジ　　　　　"\n\tnext "ずかん　　　"\n\tnext "プレイじかん@"'),
 ('engine/menus/draw_start_menu.asm', 'db "#MON@"', 'db "ポケモン@"'),
 ('engine/menus/draw_start_menu.asm', 'db "ITEM@"', 'db "どうぐ@"'),
 ('engine/menus/draw_start_menu.asm', 'db "SAVE@"', 'db "レポート@"'),
 ('engine/menus/draw_start_menu.asm', 'db "RESET@"', 'db "リセット@"'),
 ('engine/menus/draw_start_menu.asm', 'db "EXIT@"', 'db "とじる@"'),
 ('engine/menus/draw_start_menu.asm', 'db "OPTION@"', 'db "せってい@"'),
 # トレーナーカード
 ('engine/menus/start_sub_menus.asm', 'db   "NAME/"\n\tnext "MONEY/"\n\tnext "TIME/@"', 'db   "なまえ／"\n\tnext "おこづかい／"\n\tnext "プレイじかん／@"'),
 ('engine/menus/start_sub_menus.asm', 'db $76,"BADGES",$76,"@"', 'db $76,"バッジ",$76,"@"'),
 # 手持ちのサブメニューに出るフィールド技
 ('data/moves/field_move_names.asm', 'db "CUT@"\n\tdb "FLY@"', 'db "いあいぎり@"\n\tdb "そらをとぶ@"'),
 ('data/moves/field_move_names.asm', 'db "SURF@"\n\tdb "STRENGTH@"\n\tdb "FLASH@"\n\tdb "DIG@"\n\tdb "TELEPORT@"\n\tdb "SOFTBOILED@"',
                                     'db "なみのり@"\n\tdb "かいりき@"\n\tdb "フラッシュ@"\n\tdb "あなをほる@"\n\tdb "テレポート@"\n\tdb "タマゴうみ@"'),
 # 手持ち画面（わざマシンを使うとき）
 ('engine/menus/party_menu.asm', 'db "ABLE@"', 'db "おぼえられる@"'),
 ('engine/menus/party_menu.asm', 'db "NOT ABLE@"', 'db "おぼえられない@"'),
 # 名前入力
 ('engine/menus/naming_screen.asm', 'db "YOUR @"', 'db "あなたの　@"'),
 ('engine/menus/naming_screen.asm', 'db "RIVAL\'s @"', 'db "ライバルの　@"'),
 ('engine/menus/naming_screen.asm', 'db "NAME?@"', 'db "なまえ？@"'),
 ('engine/menus/naming_screen.asm', 'db "NICKNAME?@"', 'db "ニックネーム？@"'),
 # 図鑑
 ('engine/menus/pokedex.asm', 'db "SEEN@"', 'db "みつけた@"'),
 ('engine/menus/pokedex.asm', 'db "OWN@"', 'db "つかまえた@"'),
 ('engine/menus/pokedex.asm', 'db "CONTENTS@"', 'db "もくじ@"'),
 ('engine/menus/pokedex.asm', 'db   "DATA"\n\tnext "CRY"\n\tnext "AREA"\n\tnext "MOVE"\n\tnext "QUIT@"',
                              'db   "データ"\n\tnext "なきごえ"\n\tnext "ぶんぷ"\n\tnext "わざ"\n\tnext "やめる@"'),
 ('engine/menus/pokedex.asm', 'db   "LEVEL UP MOVES:@"', 'db   "レベルで　おぼえる　わざ@"'),
 ('engine/menus/pokedex.asm', 'db   "TM/HM MOVES:@"', 'db   "わざマシン@"'),
 # 設定画面（値の幅は英語版と同じにそろえる）
 ('engine/menus/options.asm', 'db "FAST@"', 'db "はやい@"'),
 ('engine/menus/options.asm', 'db "MID @"', 'db "ふつう@"'),
 ('engine/menus/options.asm', 'db "SLOW@"', 'db "おそい@"'),
 ('engine/menus/options.asm', 'db "ON @"', 'db "オン@"'),
 ('engine/menus/options.asm', 'db "OFF@"', 'db "オフ@"'),
 ('engine/menus/options.asm', 'db "SHIFT@"', 'db "いれかえ@"'),
 ('engine/menus/options.asm', 'db "SET  @"', 'db "かちぬき@"'),
 ('engine/menus/options.asm', 'db "MONO     @"', 'db "モノラル　　　　@"'),
 ('engine/menus/options.asm', 'db "EARPHONE1@"', 'db "イヤホン１　　　@"'),
 ('engine/menus/options.asm', 'db "EARPHONE2@"', 'db "イヤホン２　　　@"'),
 ('engine/menus/options.asm', 'db "EARPHONE3@"', 'db "イヤホン３　　　@"'),
 ('engine/menus/options.asm', 'db "LIGHTEST@"', 'db "とてもうすい@"'),
 ('engine/menus/options.asm', 'db "LIGHTER @"', 'db "うすい　　　@"'),
 ('engine/menus/options.asm', 'db "NORMAL  @"', 'db "ふつう　　　@"'),
 ('engine/menus/options.asm', 'db "DARKER  @"', 'db "こい　　　　@"'),
 ('engine/menus/options.asm', 'db "DARKEST @"', 'db "とてもこい　@"'),
 ('engine/menus/options.asm', 'db "CANCEL@"', 'db "キャンセル@"'),
 # パソコン
 ('engine/menus/players_pc.asm', 'db   "WITHDRAW ITEM"\n\tnext "DEPOSIT ITEM"\n\tnext "TOSS ITEM"\n\tnext "LOG OFF@"',
                                 'db   "どうぐを　ひきだす"\n\tnext "どうぐを　あずける"\n\tnext "どうぐを　すてる"\n\tnext "スイッチを　きる@"'),
 ('engine/pokemon/bills_pc.asm', 'db   "WITHDRAW <PKMN>"\n\tnext "DEPOSIT <PKMN>"\n\tnext "RELEASE <PKMN>"\n\tnext "CHANGE BOX"\n\tnext "PRINT BOX"\n\tnext "SEE YA!"',
                                 'db   "ポケモンを　つれていく"\n\tnext "ポケモンを　あずける"\n\tnext "ポケモンを　にがす"\n\tnext "ボックスを　かえる"\n\tnext "ボックスを　いんさつ"\n\tnext "さようなら！"'),
 ('engine/pokemon/bills_pc.asm', 'db   "STATS"\n\tnext "CANCEL@"', 'db   "つよさをみる"\n\tnext "キャンセル@"'),
 # 手持ちのポケモンを選んだときのメニュー
 ('engine/menus/text_box.asm', 'db   "STATS"\n\tnext "SWITCH"\n\tnext "CANCEL@"', 'db   "つよさをみる"\n\tnext "ならびかえ"\n\tnext "キャンセル@"'),
 # 店・道具
 ('data/text_boxes.asm', 'db   "BUY"\n\tnext "SELL"\n\tnext "QUIT@"', 'db   "かいにきた"\n\tnext "うりにきた"\n\tnext "さようなら@"'),
 ('data/text_boxes.asm', 'db   "USE"\n    next "INFO"\n    next "TOSS@"', 'db   "つかう"\n    next "せつめい"\n    next "すてる@"'),
 ('data/text_boxes.asm', 'db "MONEY@"', 'db "おこづかい@"'),
 ('data/text_boxes.asm', 'db   "SWITCH"\n\tnext "STATS"\n\tnext "CANCEL@"', 'db   "いれかえる"\n\tnext "つよさをみる"\n\tnext "キャンセル@"'),
 ('home/list_menu.asm', 'db "CANCEL@"', 'db "やめる@"'),
 # 「ポケモン」「トレーナー」などを出す特殊コード
 ('home/text.asm', 'TMCharText::      db "TM@"', 'TMCharText::      db "わざマシン@"'),
 ('home/text.asm', 'TrainerCharText:: db "TRAINER@"', 'TrainerCharText:: db "トレーナー@"'),
 ('home/text.asm', 'PCCharText::      db "PC@"', 'PCCharText::      db "パソコン@"'),
 ('home/text.asm', 'RocketCharText::  db "ROCKET@"', 'RocketCharText::  db "ロケットだん@"'),
 ('home/text.asm', 'PlacePOKeText::   db "POKé@"', 'PlacePOKeText::   db "ポケ@"'),
 ('home/text.asm', 'EnemyText::       db "Enemy @"', 'EnemyText::       db "てきの　@"'),
 ('home/text.asm', 'PlacePKMNText::   db "<PK><MN>@"', 'PlacePKMNText::   db "ポケモン@"'),
 # 戦闘
 ('engine/battle/core.asm', 'db "OLD MAN@"', 'db "じいさん@"'),
 ('engine/battle/core.asm', 'db "PROF.OAK@"', 'db "オーキド@"'),
 ('engine/battle/core.asm', 'db "WHICH TECHNIQUE?@"', 'db "どの　わざ？@"'),
 ('engine/battle/core.asm', 'db "Disabled!@"', 'db "つかえない！@"'),
 ('engine/battle/end_of_battle.asm', 'db "YOU WIN@"', 'db "かち@"'),
 ('engine/battle/end_of_battle.asm', 'db "YOU LOSE@"', 'db "まけ@"'),
 ('engine/battle/end_of_battle.asm', 'db "  DRAW@"', 'db "ひきわけ@"'),
 # フィールドでの技
 ('engine/overworld/field_moves.asm', 'text "The water is calm."\n\tline "Would you like to"\n\tcont "SURF?@@"',
                                      'text "みずが　しずかだ"\n\tline "なみのりを　しますか？@@"'),
 ('engine/overworld/field_moves.asm', 'text "This tree can be"\n\tline "CUT!@@"', 'text "この　きは"\n\tline "きれそうだ！@@"'),
 ('engine/overworld/field_moves.asm', 'text "Would you like to"\n\tline "use CUT?@@"', 'text "いあいぎりを"\n\tline "つかいますか？@@"'),
 # 殿堂入り
 ('engine/movie/hall_of_fame.asm', 'db "HALL OF FAME@"', 'db "でんどういり@"'),
 ('engine/movie/hall_of_fame.asm', 'db   "LEVEL/"\n\tnext "TYPE1/"\n\tnext "TYPE2/@"', 'db   "レベル／"\n\tnext "タイプ１／"\n\tnext "タイプ２／@"'),
 ('engine/movie/hall_of_fame.asm', 'db "YELLOW@"', 'db "イエロー@"'),
 ('engine/movie/hall_of_fame.asm', 'db "LEGACY@"', 'db "レガシー@"'),
 ('engine/movie/hall_of_fame.asm', 'db "PLAY TIME@"', 'db "プレイじかん@"'),
 ('engine/movie/hall_of_fame.asm', 'db "MONEY@"', 'db "おこづかい@"'),
 # そのほか
 ('engine/events/vending_machine.asm', 'db   "FRESH WATER"\n\tnext "SODA POP"\n\tnext "LEMONADE"\n\tnext "CANCEL@"',
                                       'db   "おいしいみず"\n\tnext "サイコソーダ"\n\tnext "ミックスオレ"\n\tnext "やめる@"'),
 ('engine/events/hidden_objects/bills_house_pc.asm', 'db   "EEVEE"\n\tnext "FLAREON"\n\tnext "JOLTEON"\n\tnext "VAPOREON"\n\tnext "CANCEL@"',
                                                     'db   "イーブイ"\n\tnext "ブースター"\n\tnext "サンダース"\n\tnext "シャワーズ"\n\tnext "やめる@"'),
 ('engine/events/prize_menu.asm', 'db "NO THANKS@"', 'db "いらない@"'),
 ('engine/events/prize_menu.asm', 'db "COIN@"', 'db "コイン@"'),
 ('engine/link/print_waiting_text.asm', 'db "Waiting...!@"', 'db "しょうしょう　おまちください！@"'),
 ('engine/link/cable_club.asm', 'db "PLEASE WAIT!@"', 'db "おまちください！@"'),
 ('engine/link/cable_club.asm', 'db "Trade completed!@"', 'db "こうかんが　おわりました！@"'),
 ('engine/link/cable_club.asm', 'db   "Too bad! The trade"\n\tnext "was canceled!@"', 'db   "ざんねん！　こうかんは"\n\tnext "とりやめに　なりました！@"'),
 ('engine/items/town_map.asm', 'db "\'s NEST@"', 'db "の　すみか@"'),
 ('engine/items/town_map.asm', 'db " AREA UNKNOWN@"', 'db "　ぶんぷ　ふめい@"'),
 ('engine/movie/oak_speech/oak_speech2.asm', 'db "NAME@"', 'db "なまえ@"'),
]

errors = []
for path, old, new in R:
    t = open(path, encoding='utf-8').read()
    if new in t and old not in t:
        continue
    n = t.count(old)
    if n == 0:
        errors.append(f'見つからない: {path}: {old[:40]!r}')
        continue
    t = t.replace(old, new)
    open(path, 'w', encoding='utf-8').write(t)
if errors:
    print('\n'.join(errors)); sys.exit(1)
print(f'{len(R)} 件 OK')
