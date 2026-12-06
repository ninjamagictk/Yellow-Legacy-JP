_DaycareGentlemanIntroText::
	text "わしは"
	line "そだてやを　しておる。"

	para "おまえさんの"
	line "ポケモンを　1ぴき"
	cont "そだてて　やろうか？"
	done

_DaycareGentlemanWhichMonText::
	text "どの　ポケモンを"
	line "そだてるかね？"
	prompt

_DaycareGentlemanWillLookAfterMonText::
	text "よし　しばらく"
	line "@"
	text_ram wcd6d
	text "を"
	cont "あずかろう。"
	prompt

_DaycareGentlemanComeSeeMeInAWhileText::
	text "しばらく　したら"
	line "また　おいで。"
	done

_DaycareGentlemanMonHasGrownText::
	text "おまえさんの"
	line "@"
	text_ram wcd6d
	text "は"
	cont "ずいぶん　せいちょう"
	cont "したぞ！"

	para "レベルが　@"
	text_decimal wDayCareNumLevelsGrown, 1, 3
	text "も"
	line "あがったんじゃ！"

	para "わしは　すごいじゃろ？"
	prompt

_DaycareGentlemanOweMoneyText::
	text "ひきとりには　@"
	text_bcd wDayCareTotalCost, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "円"
	line "いただくよ。"
	done

_DaycareGentlemanGotMonBackText::
	text "<PLAYER>は"
	line "@"
	text_ram wDayCareMonName
	text "を"
	cont "ひきとった！"
	done

_DaycareGentlemanMonNeedsMoreTimeText::
	text "もう　きたのかね？"
	line "@"
	text_ram wcd6d
	text "は"
	cont "もう　すこし"
	cont "あずかって　おきたいの。"
	prompt

_DaycareGentlemanAllRightThenText::
	text "それじゃ"
	line "@"
	text_end

_DaycareGentlemanComeAgainText::
	text "また　おいで。"
	done

_DaycareGentlemanNoRoomForMonText::
	text "ポケモンを　つれて"
	line "いく　よゆうが"
	cont "ないようじゃな！"
	done

_DaycareGentlemanOnlyHaveOneMonText::
	text "てもちの　ポケモンが"
	line "1ぴき　だけでは"
	cont "あずかれんよ。"
	done

_DaycareGentlemanCantAcceptMonWithHMText::
	text "ひでんわざを"
	line "おぼえた　ポケモンは"
	cont "あずかれんよ。"
	done

_DaycareGentlemanHeresYourMonText::
	text "ありがとう！"
	line "ポケモンを　かえすよ！"
	prompt

_DaycareGentlemanNotEnoughMoneyText::
	text "おいおい"
	line "おかねが　たりんぞ！"
	done
