; rst vectors (unused)

SECTION "rst0", ROM0[$0000]
_Bankswitch::
    jp Bankswitch

	ds $08 - @, 0 ; unused

SECTION "rst8", ROM0[$0008]
; 日本語化: 濁点・半濁点付きの文字 ($05-$48) を、元のかな + 1行上の ﾞ/ﾟ に分けて描く。
; PlaceNextChar から rst $08 で呼ばれる。入力 a = 文字、hl = 描画先。
; 出力 a = 実際に描く文字。範囲外の文字はそのまま返す。$0008-$0037 に収めること。
PlaceDakuten::
	cp $49
	ret nc
	cp $05
	ret c
	push bc
	ld b, "ﾞ"
	cp $40
	jr nc, .handakuten
	cp $26
	jr c, .katakana
	add $10 ; ひらがな: $26-$3e -> $b6-$ce
.katakana
	add $80 ; カタカナ: $05-$1c -> $85-$9c
.place
	push hl
	push af
	ld a, l
	sub SCREEN_WIDTH
	ld l, a
	jr nc, .no_borrow
	dec h
.no_borrow
	ld [hl], b
	pop af
	pop hl
	pop bc
	ret

.handakuten
	ld b, "ﾟ"
	cp $44
	jr c, .handakuten_katakana
	add $2d ; ぱ-ぽ: $44-$48 -> $ca-$ce
.handakuten_katakana
	add $59 ; パ-ポ: $40-$43 -> $99-$9c
	jr .place

	assert @ <= $0038, "PlaceDakuten overflows into rst38"
	ds $38 - @, 0 ; unused

SECTION "rst38", ROM0[$0038]
	rst $38

	ds $40 - @, 0 ; unused


; Game Boy hardware interrupts

SECTION "vblank", ROM0[$0040]
	jp VBlank

	ds $48 - @, 0 ; unused

SECTION "lcd", ROM0[$0048]
	jp LCDC

	ds $50 - @, 0 ; unused

SECTION "timer", ROM0[$0050]
	jp Timer

	ds $58 - @, 0 ; unused

SECTION "serial", ROM0[$0058]
	jp Serial

	ds $60 - @, 0 ; unused

SECTION "joypad", ROM0[$0060]
	reti


SECTION "Header", ROM0[$0100]

Start::
; Nintendo requires all Game Boy ROMs to begin with a nop ($00) and a jp ($C3)
; to the starting address.
	nop
	jp _Start

; The Game Boy cartridge header data is patched over by rgbfix.
; This makes sure it doesn't get used for anything else.

	ds $0150 - @
