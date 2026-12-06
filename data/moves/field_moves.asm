FieldMoveDisplayData:
	; move id, FieldMoveNames index, leftmost tile
	; (leftmost tile = -1 + tile column in which the first
	;  letter of the move's name should be displayed)
	db CUT,        1, $0C
	db FLY,        2, $0C
	db ANIM_B4,    3, $0C ; unused
	db SURF,       4, $0C
	db STRENGTH,   5, $0C ; 日本語化: 名前が5文字以内なので枠を広げない
	db FLASH,      6, $0C
	db DIG,        7, $0C
	db TELEPORT,   8, $0C
	db SOFTBOILED, 9, $0C
	db -1 ; end
