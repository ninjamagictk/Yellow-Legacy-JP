_CinnabarLabFossilRoomScientist1Text::
	text "ハロー！"

	para "ワタシ　えらい"
	line "はかせ　ネ！"

	para "ここで　めずらしい"
	line "ポケモンの　カセキ"
	cont "けんきゅう　してる！"

	para "アナタ！"
	line "カセキ　もってるカ？"
	prompt

_CinnabarLabFossilRoomScientist1NoFossilsText::
	text "ない！"
	line "ざんねん　ネ！"
	done

_CinnabarLabFossilRoomScientist1GoForAWalkText::
	text "すこし"
	line "じかん　かかる！"

	para "アナタ　ちょっと"
	line "さんぽ　してくる！"
	done

_CinnabarLabFossilRoomScientist1FossilIsBackToLifeText::
	text "どこ　いってた？"

	para "アナタの　カセキ"
	line "いきかえった　ヨ！"

	para "ワタシの　おもった"
	line "とおり　@"
	text_ram wStringBuffer
	text "だった！"
	prompt

_CinnabarLabFossilRoomScientist1SeesFossilText::
	text "オウ！　それは"
	line "@"
	text_ram wcd6d
	text "！"

	para "もう　ぜつめつした"
	line "ポケモン"
	cont "@"
	text_ram wStringBuffer
	text "の"
	cont "カセキ　ネ！"

	para "ワタシの"
	line "ふっかつマシンで"
	cont "その　ポケモン"
	cont "いきかえる　ヨ！"
	done

_CinnabarLabFossilRoomScientist1TakesFossilText::
	text "さあ！　はやく"
	line "それ　わたす！"

	para "<PLAYER>は"
	line "@"
	text_ram wcd6d
	text "を"
	cont "わたした！"
	prompt

_CinnabarLabFossilRoomScientist1GoForAWalkText2::
	text "すこし"
	line "じかん　かかる！"

	para "アナタ　ちょっと"
	line "さんぽ　してくる！"
	done

_CinnabarLabFossilRoomScientist1ComeAgainText::
	text "アイヤー！"
	line "また　くる　ヨ！"
	done
