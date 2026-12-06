_Route1Youngster1MartSampleText::
	text "こんにちは！"
	line "ぼく　フレンドリィショップの"
	cont "てんいんです！"

	para "べんりな　おみせなので"
	line "トキワシティに　きたら"
	cont "ぜひ　よってください。"

	para "そうだ！　おためしに"
	line "これを　どうぞ！"
	prompt

_Route1Youngster1GotPotionText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer
	text "を　もらった！@"
	text_end

_Route1Youngster1AlsoGotPokeballsText::
	text "ポケモンを　つかまえる"
	line "モンスターボールも"
	cont "おいてますよ！"
	done

_Route1Youngster1NoRoomText::
	text "にもつが"
	line "いっぱい　みたいですね！"
	done

_Route1Youngster2Text::
	text "きそポイントって"
	line "しってる？"

	para "ポケモンは"
	line "たたかうと"
	cont "けいけんちを　もらう。"

	para "そのとき　あいての"
	line "トレーナーの　ポケモンには"
	cont "ない　ぶんだけ"
	cont "のうりょくが　のびるんだ。"

	para "レベル5から　レベル50まで"
	line "そだてた　ポケモンは"
	cont "レベル60の　あいてと"
	cont "おなじくらいの"
	cont "つよさに　なることも"
	cont "あるんだよ！"
	done

_Route1SignText::
	text "1ばん　どうろ"
	line "マサラタウン　⋯"
	cont "トキワシティ"
	done

_OakBeforeBattleText::
	text "オーキド『おや　まあ！"
	
	para "ひるやすみの　ところを"
	line "みつかって　しまったな！"

	para "<PLAYER>　ほんとうに"
	line "りっぱに　なったのう！"

	para "きみの　ポケモンリーグへの"
	line "ちょうせんを　みて"
	cont "むかし　わすれた"
	cont "わしの　ちが"
	cont "また　さわぎだしたわい⋯"

	para "どうじゃ　ひとつ"
	line "てあわせ　せんか？』"
	done

_OakRealChallengeBattleText::
	text "よし！"

	para "ほんきで"
	line "いくぞ！"
	done

_OakRefusedBattleText::
	text "では　また"
	line "こんどに　しよう！"
	done

_OakDefeatedText::
	text "ううむ⋯"

	para "わしも　まだまだ"
	line "べんきょう　ぶそくじゃ！"
	prompt

_OakWonText::
	text "これでも　むかしは"
	line "ばりばりの"
	cont "トレーナー　だったのじゃ！"
	prompt

_OakPostBattleText::
	text "みごとじゃ"
	line "<PLAYER>！"

	para "きみの　じつりょくは"
	line "よく　わかった。"

	para "わしも　としで"
	line "すこし　うでが"
	cont "なまって　おったようじゃ。"

	para "よい　トレーナーは"
	line "つねに　うえを　めざす。"
	cont "わしも　そうしよう。"

	para "きみの　たびが　これからも"
	line "せいちょうと　はっけんに"
	cont "みちたものに"
	cont "なりますように。"
	done