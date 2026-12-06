; 日本語化: 50音の文字盤の大きさ（data/text/alphabets.asm）
DEF NAMING_COLUMNS EQU 10
DEF NAMING_LAST_COLUMN EQU (NAMING_COLUMNS - 1) * 2 ; カーソルのX座標
DEF NAMING_SWITCH_ROW EQU 7 ; ひらがな／カタカナの切り替えの行（1-6行目が文字盤）
DEF NAMING_MAX_LENGTH EQU 5 ; 名前の最大の長さ（日本語版と同じ）
DEF NAMING_NAME_X EQU 11 ; 入力中の名前を書く位置

AskName:
	call SaveScreenTilesToBuffer1
	call GetPredefRegisters
	push hl
	ld a, [wIsInBattle]
	dec a
	hlcoord 0, 0
	lb bc, 4, 11
	call z, ClearScreenArea ; only if in wild battle
	ld a, [wcf91]
	ld [wd11e], a
	call GetMonName
	ld hl, DoYouWantToNicknameText
	call PrintText
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID
	pop hl
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .declinedNickname
	ld a, [wUpdateSpritesEnabled]
	push af
	xor a
	ld [wUpdateSpritesEnabled], a
	push hl
	ld a, NAME_MON_SCREEN
	ld [wNamingScreenType], a
	call DisplayNamingScreen
	ld a, [wIsInBattle]
	and a
	jr nz, .inBattle
	call ReloadMapSpriteTilePatterns
.inBattle
	call LoadScreenTilesFromBuffer1
	pop hl
	pop af
	ld [wUpdateSpritesEnabled], a
	ld a, [wStringBuffer]
	cp "@"
	ret nz
.declinedNickname
	ld d, h
	ld e, l
	ld hl, wcd6d
	ld bc, NAME_LENGTH
	jp CopyData

DoYouWantToNicknameText:
	text_far _DoYouWantToNicknameText
	text_end

DisplayNameRaterScreen::
	ld hl, wBuffer
	xor a
	ld [wUpdateSpritesEnabled], a
	ld a, NAME_MON_SCREEN
	ld [wNamingScreenType], a
	call DisplayNamingScreen
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call LoadGBPal
	ld a, [wStringBuffer]
	cp "@"
	jr z, .playerCancelled
	ld hl, wPartyMonNicks
	ld bc, NAME_LENGTH
	ld a, [wWhichPokemon]
	call AddNTimes
	ld e, l
	ld d, h
	ld hl, wBuffer
	ld bc, NAME_LENGTH
	call CopyData
	and a
	ret
.playerCancelled
	scf
	ret

DisplayNamingScreen:
	push hl
	ld hl, wd730
	set 6, [hl]
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call LoadHpBarAndStatusTilePatterns
	call LoadEDTile
	farcall LoadMonPartySpriteGfx
	; 日本語化: 文字盤は10列にしたので、左右の枠は描かない
	call PrintNamingText
	ld a, 3
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wLastMenuItem], a
	ld [wCurrentMenuItem], a
	xor a
	ld [wTopMenuItemX], a
	ld a, $ff
	ld [wMenuWatchedKeys], a
	ld a, NAMING_SWITCH_ROW
	ld [wMaxMenuItem], a
	ld a, "@"
	ld [wStringBuffer], a
	xor a
	ld hl, wNamingScreenSubmitName
	ld [hli], a
	ld [hli], a
	ld [wAnimCounter], a
.selectReturnPoint
	call PrintAlphabet
	call GBPalNormal
.ABStartReturnPoint
	ld a, [wNamingScreenSubmitName]
	and a
	jr nz, .submitNickname
	call PrintNicknameAndUnderscores
.dPadReturnPoint
	call PlaceMenuCursor
.inputLoop
	ld a, [wCurrentMenuItem]
	push af
	farcall AnimatePartyMon_ForceSpeed1
	pop af
	ld [wCurrentMenuItem], a
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	and a
	jr z, .inputLoop
	ld hl, .namingScreenButtonFunctions
.checkForPressedButton
	sla a
	jr c, .foundPressedButton
	inc hl
	inc hl
	inc hl
	inc hl
	jr .checkForPressedButton
.foundPressedButton
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push de
	jp hl

.submitNickname
	pop de
	ld hl, wStringBuffer
	ld bc, NAME_LENGTH
	call CopyData
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call ClearSprites
	call RunDefaultPaletteCommand
	call GBPalNormal
	xor a
	ld [wAnimCounter], a
	ld hl, wd730
	res 6, [hl]
	ld a, [wIsInBattle]
	and a
	jp z, LoadTextBoxTilePatterns
	jpfar LoadHudTilePatterns

.namingScreenButtonFunctions
	dw .dPadReturnPoint
	dw .pressedDown
	dw .dPadReturnPoint
	dw .pressedUp
	dw .dPadReturnPoint
	dw .pressedLeft
	dw .dPadReturnPoint
	dw .pressedRight
	dw .ABStartReturnPoint
	dw .pressedStart
	dw .selectReturnPoint
	dw .pressedSelect
	dw .ABStartReturnPoint
	dw .pressedB
	dw .ABStartReturnPoint
	dw .pressedA

.pressedA_changedCase
	pop de
	ld de, .selectReturnPoint
	push de
.pressedSelect
	ld a, [wAlphabetCase]
	xor $1
	ld [wAlphabetCase], a
	ret

.pressedStart
	ld a, 1
	ld [wNamingScreenSubmitName], a
	ret

; 日本語化: 押した位置の文字で処理を決める（終わり・濁点・半濁点・ふつうの文字）
.pressedA
	ld a, [wCurrentMenuItem]
	cp NAMING_SWITCH_ROW
	jr z, .pressedA_changedCase
	ld hl, wMenuCursorLocation
	ld a, [hli]
	ld h, [hl]
	ld l, a
	inc hl
	ld a, [hl]
	cp "<ED>"
	jr z, .pressedStart
	ld de, Dakutens
	cp "ﾞ"
	jr z, .addDakuten
	ld de, Handakutens
	cp "ﾟ"
	jr z, .addDakuten
	ld [wNamingScreenLetter], a
	call CalcStringLength
	ld a, c
	cp NAMING_MAX_LENGTH
	jr c, .addLetter
	ret

; 直前の文字に濁点（半濁点）をつける。もうついていれば外す。de = 対応表
.addDakuten
	push de
	call CalcStringLength
	pop de
	ld a, c
	and a
	ret z
	dec hl
	ld b, [hl]
.dakutenLoop
	ld a, [de]
	cp -1
	ret z
	inc de
	cp b
	jr z, .replaceLetter ; 濁点のない文字 → 次のバイト（濁点つき）にする
	ld a, [de]
	inc de
	cp b
	jr nz, .dakutenLoop
	dec de
	dec de ; 濁点つきの文字 → 前のバイト（濁点なし）にもどす
.replaceLetter
	ld a, [de]
	ld [hl], a
	ld a, SFX_PRESS_AB
	jp PlaySound

.addLetter
	ld a, [wNamingScreenLetter]
	ld [hli], a
	ld [hl], "@"
	ld a, SFX_PRESS_AB
	call PlaySound
	ret
.pressedB
	ld a, [wNamingScreenNameLength]
	and a
	ret z
	call CalcStringLength
	dec hl
	ld [hl], "@"
	ret
.pressedRight
	ld a, [wCurrentMenuItem]
	cp NAMING_SWITCH_ROW
	ret z ; can't scroll right on bottom row
	ld a, [wTopMenuItemX]
	cp NAMING_LAST_COLUMN
	jp z, .wrapToFirstColumn
	inc a
	inc a
	jr .done
.wrapToFirstColumn
	xor a
	jr .done
.pressedLeft
	ld a, [wCurrentMenuItem]
	cp NAMING_SWITCH_ROW
	ret z ; can't scroll left on bottom row
	ld a, [wTopMenuItemX]
	and a
	jp z, .wrapToLastColumn
	dec a
	dec a
	jr .done
.wrapToLastColumn
	ld a, NAMING_LAST_COLUMN
	jr .done
.pressedUp
	ld a, [wCurrentMenuItem]
	dec a
	ld [wCurrentMenuItem], a
	and a
	ret nz
	ld a, NAMING_SWITCH_ROW ; wrap to bottom row
	ld [wCurrentMenuItem], a
	xor a ; force left column
	jr .done
.pressedDown
	ld a, [wCurrentMenuItem]
	inc a
	ld [wCurrentMenuItem], a
	cp NAMING_SWITCH_ROW + 1
	jr nz, .wrapToTopRow
	ld a, $1
	ld [wCurrentMenuItem], a
	ld a, [wTopMenuItemX]
	jr .done
.wrapToTopRow
	cp NAMING_SWITCH_ROW
	ret nz
	xor a
.done
	ld [wTopMenuItemX], a
	jp EraseMenuCursor

LoadEDTile:
; In Red/Blue, the bank for the ED_tile was defined incorrectly as bank0
; Luckily, the MBC3 treats loading $0 into $2000-$2fff range as loading bank1 into $4000-$7fff range
; Because Yellow uses the MBC5, loading $0 into $2000 - $2fff range will load bank0 instead of bank1 and thus incorrectly load the tile
; Instead of defining the correct bank, GameFreak decided to simply copy the ED_Tile in the function during HBlank
	ld de, ED_Tile
	ld hl, vFont tile $70
	ld c, $4 ; number of copies needed
.waitForHBlankLoop
	ldh a, [rSTAT]
	and %10 ; in HBlank?
	jr nz, .waitForHBlankLoop
	ld a, [de]
	ld [hli], a
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	ld [hli], a
	inc de
	dec c
	jr nz, .waitForHBlankLoop
	ret

ED_Tile:
	INCBIN "gfx/font/ED.1bpp"
ED_TileEnd:

PrintAlphabet:
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld a, [wAlphabetCase]
	and a
	ld de, LowerCaseAlphabet
	jr nz, .lowercase
	ld de, UpperCaseAlphabet
.lowercase
	push de
	hlcoord 0, 16
	lb bc, 1, SCREEN_WIDTH
	call ClearScreenArea ; 切り替えの見出しの濁点を消す
	pop de
	hlcoord 1, 5
	lb bc, NAMING_SWITCH_ROW - 1, NAMING_COLUMNS
.outerLoop
	push bc
.innerLoop
	ld a, [de]
	ld [hli], a
	inc hl
	inc de
	dec c
	jr nz, .innerLoop
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .outerLoop
	call PlaceString
	ld a, $1
	ldh [hAutoBGTransferEnabled], a
	jp Delay3

INCLUDE "data/text/alphabets.asm"
INCLUDE "data/text/dakutens.asm"

PrintNicknameAndUnderscores:
	call CalcStringLength
	ld a, c
	ld [wNamingScreenNameLength], a
	; 日本語化: 名前は5文字まで。濁点が1行上に出るので、その行もいっしょに消す
	hlcoord NAMING_NAME_X, 1
	lb bc, 2, NAMING_MAX_LENGTH
	call ClearScreenArea
	hlcoord NAMING_NAME_X, 2
	ld de, wStringBuffer
	call PlaceString
	hlcoord NAMING_NAME_X, 3
	ld b, NAMING_MAX_LENGTH
	ld a, $76 ; underscore tile id
.placeUnderscoreLoop
	ld [hli], a
	dec b
	jr nz, .placeUnderscoreLoop
	ld a, [wNamingScreenNameLength]
	cp NAMING_MAX_LENGTH
	jr nz, .emptySpacesRemaining
	; when all spaces are filled, force the cursor onto the ED tile
	call EraseMenuCursor
	ld a, NAMING_LAST_COLUMN ; "ED" x coord
	ld [wTopMenuItemX], a
	ld a, NAMING_SWITCH_ROW - 1 ; "ED" y coord
	ld [wCurrentMenuItem], a
	ld a, NAMING_MAX_LENGTH - 1 ; keep the last underscore raised
.emptySpacesRemaining
	ld c, a
	ld b, $0
	hlcoord NAMING_NAME_X, 3
	add hl, bc
	ld [hl], $77 ; raised underscore tile id
	ret

; calculates the length of the string at wStringBuffer and stores it in c
CalcStringLength:
	ld hl, wStringBuffer
	ld c, $0
.loop
	ld a, [hl]
	cp "@"
	ret z
	inc hl
	inc c
	jr .loop

PrintNamingText:
	hlcoord 0, 1
	ld a, [wNamingScreenType]
	ld de, YourTextString
	and a
	jr z, .notNickname
	ld de, RivalsTextString
	dec a
	jr z, .notNickname
	ld a, [wcf91]
	ld [wMonPartySpriteSpecies], a
	push af
	farcall WriteMonPartySpriteOAMBySpecies
	pop af
	ld [wd11e], a
	call GetMonName
	hlcoord 4, 1
	call PlaceString
	ld hl, $1
	add hl, bc
	ld [hl], "の" ; leftover from Japanese version; blank tile $c9 in English
	hlcoord 1, 3
	ld de, NicknameTextString
	jr .placeString
.notNickname
	call PlaceString
	ld l, c
	ld h, b
	ld de, NameTextString
.placeString
	jp PlaceString

YourTextString:
	db "あなたの　@"

RivalsTextString:
	db "ライバルの　@"

NameTextString:
	db "なまえ？@"

NicknameTextString:
	db "ニックネーム？@"
