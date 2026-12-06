; 日本語化: 状態異常を3文字分の場所に書く。濁点を描くため PlaceString を使う。
; 「どく」は濁点が左どなりの名前にかからないよう、1文字右に寄せる。
PrintStatusAilment::
	ld a, [de]
	bit PSN, a
	ld de, .psn
	jr nz, .print
	bit BRN, a
	ld de, .brn
	jr nz, .print
	bit FRZ, a
	ld de, .frz
	jr nz, .print
	bit PAR, a
	ld de, .par
	jr nz, .print
	and SLP_MASK
	ret z
	ld de, .slp
.print
	call PlaceString
	or 1 ; 呼び出し元には「書いた」(nz) を返す
	ret

.psn db "　どく@"
.brn db "やけど@"
.frz db "こおり@"
.par db "まひ@"
.slp db "ねむり@"
