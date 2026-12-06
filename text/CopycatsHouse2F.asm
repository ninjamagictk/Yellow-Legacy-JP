_CopycatsHouse2FCopycatDoYouLikePokemonText::
	text "<PLAYER>『やあ！"
	line "ポケモン　すき？』"

	para "<PLAYER>『いや"
	line "こっちが　きいたんだけど。』"

	para "<PLAYER>『え？"
	line "へんな　ひと！』"

	para "ものまねむすめ『ん？"
	line "まねを　やめろって？"

	para "でも　それが"
	line "いちばんの　しゅみ"
	cont "なんだもん！』"
	prompt

_CopycatsHouse2FCopycatTM31PreReceiveText::
	text "わあ！"
	line "ピッピにんぎょう！"

	para "わたしに？"
	line "ありがとう！"

	para "じゃあ　これを"
	line "あげるね！"
	prompt

_CopycatsHouse2FCopycatReceivedTM31Text::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer
	text "を"
	cont "もらった！@"
	text_end

_CopycatsHouse2FCopycatTM31Explanation1Text::
	text_start

	para "わざマシン31は"
	line "わたしの　だいすきな"
	cont "ものまね！"

	para "いい　ポケモンに"
	line "つかってね！@"
	text_end

_CopycatsHouse2FCopycatTM31Explanation2Text::
	text "<PLAYER>『やあ！"
	line "わざマシン31"
	cont "ありがとう！』"

	para "<PLAYER>『え？』"

	para "<PLAYER>『ひとの"
	line "まねを　するのが"
	cont "そんなに　たのしいの？』"

	para "ものまねむすめ『うん！"
	line "さいこう！』"
	done

_CopycatsHouse2FCopycatTM31NoRoomText::
	text "これ"
	line "いらないの？@"
	text_end

_CopycatsHouse2FDoduoText::
	text "ドードー『ギーッ！』"

	para "かがみよ　かがみ"
	line "せかいで　いちばん"
	cont "うつくしいのは"
	cont "だあれ？"
	done

_CopycatsHouse2FRareDollText::
	text "めずらしい"
	line "ポケモンだ！　あれ？"
	cont "ただの　にんぎょうだ！"
	done

_CopycatsHouse2FSNESText::
	text "マリオが　バケツを"
	line "かぶっている"
	cont "ゲームだ！"
	done

_CopycatsHouse2FPCMySecretsText::
	text "⋯"

	para "わたしの　ひみつ！"

	para "とくぎ　ものまね！"
	line "しゅみ"
	cont "にんぎょう　あつめ！"
	cont "すきな　ポケモン"
	cont "ピッピ！"
	done

_CopycatsHouse2FPCCantSeeText::
	text "あれ？　みえない！"
	done
