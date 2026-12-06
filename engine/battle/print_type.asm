; [wd0b5] = pokemon ID
; hl = dest addr
PrintMonType:
	call GetPredefRegisters
	push hl
	call GetMonHeader
	pop hl
	push hl
	ld a, [wMonHType1]
	call PrintType
	ld a, [wMonHType1]
	ld b, a
	ld a, [wMonHType2]
	cp b
	pop hl
	jr z, EraseType2Text
	ld bc, SCREEN_WIDTH * 2
	add hl, bc

; a = type
; hl = dest addr
PrintType:
	push hl
	jr PrintType_

; erase "TYPE2/" if the mon only has 1 type
; 日本語化: タイプ名は見出し「タイプ１／」と同じ行の5文字右に書くので、
; 2行下の5文字左にある「タイプ２／」（5文字）を消す。
; 見出しの1行上にある半濁点（プ の ゜）もいっしょに消す。
EraseType2Text:
	ld a, " "
	ld bc, SCREEN_WIDTH - 5
	add hl, bc
	ld bc, 5
	call FillMemory
	ld bc, SCREEN_WIDTH - 5
	add hl, bc
	ld bc, 5
	jp FillMemory

PrintMoveType:
	call GetPredefRegisters
	push hl
	ld a, [wPlayerMoveType]
; fall through

PrintType_:
	add a
	ld hl, TypeNames
	ld e, a
	ld d, $0
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	jp PlaceString

INCLUDE "data/types/names.asm"
