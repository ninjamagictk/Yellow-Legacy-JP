TradeMons:
; entries correspond to TRADE_FOR_* constants
	table_width 3 + NAME_LENGTH, TradeMons
	; give mon, get mon, dialog id, nickname
	; The two instances of TRADE_DIALOGSET_EVOLUTION are a leftover
	; from the Japanese Blue trades, which used species that evolve.
	; Japanese Red and Green used TRADE_DIALOGSET_CASUAL, and had
	; the same species as English Red and Blue.
	db LICKITUNG,  DUGTRIO,  TRADE_DIALOGSET_CASUAL,    "グリオ@@@@@@@@"
	db CLEFAIRY,   MR_MIME,  TRADE_DIALOGSET_CASUAL,    "マイルス@@@@@@@"
	db BUTTERFREE, BEEDRILL, TRADE_DIALOGSET_HAPPY,     "ハリハリ@@@@@@@" ; unused
	db KANGASKHAN, MUK,      TRADE_DIALOGSET_CASUAL,    "ベタベタ@@@@@@@"
	db MEW,        MEW,      TRADE_DIALOGSET_HAPPY,     "バート@@@@@@@@" ; unused
	db TANGELA,    PARASECT, TRADE_DIALOGSET_CASUAL,    "スパイク@@@@@@@"
	db POLIWHIRL,  JYNX,     TRADE_DIALOGSET_EVOLUTION, "ローラ@@@@@@@@"
	db GOLDUCK,    RHYDON,   TRADE_DIALOGSET_EVOLUTION, "ベル@@@@@@@@@"
	db GROWLITHE,  DEWGONG,  TRADE_DIALOGSET_HAPPY,     "セザンヌ@@@@@@@"
	db CUBONE,     MACHOKE,  TRADE_DIALOGSET_HAPPY,     "リッキー@@@@@@@"
	assert_table_length NUM_NPC_TRADES
