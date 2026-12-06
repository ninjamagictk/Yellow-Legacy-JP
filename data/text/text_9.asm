_ItemUseBallText00::
	text "ボールを　はじかれた！"

	para "この　ポケモンは"
	line "つかまえられない！"
	prompt

_ItemUseBallText01::
	text "ポケモンに"
	line "あたらなかった！"
	prompt

_ItemUseBallText02::
	text "だめだ！　ポケモンが"
	line "ボールから　でてしまった！"
	prompt

_ItemUseBallText03::
	text "ああ！"
	line "つかまえたと　おもったのに！"
	prompt

_ItemUseBallText04::
	text "ざんねん！"
	line "もうすこしで　つかまえられたのに！"
	prompt

_ItemUseBallText05::
	text "やったー！"
	line "@"
	text_ram wEnemyMonNick
	text "を"
	cont "つかまえたぞ！@"
	text_end

_ItemUseBallText07::
	text_ram wBoxMonNicks
	text "は"
	line "マサキの　パソコンに"
	cont "てんそうされた！"
	prompt

_ItemUseBallText08::
	text_ram wBoxMonNicks
	text "は"
	line "だれかの　パソコンに"
	cont "てんそうされた！"
	prompt

_ItemUseBallText06::
	text "@"
	text_ram wEnemyMonNick
	text "の　データが"
	line "あたらしく　ポケモンずかんに"
	cont "とうろく　されます！@"
	text_end

_SurfingGotOnText::
	text "<PLAYER>は"
	line "@"
	text_ram wcd6d
	text "に　のった！"
	prompt

_SurfingNoPlaceToGetOffText::
	text "ここでは"
	line "おりられない！"
	prompt

_RefusingText::
	text_ram wcd6d
	text "は"
	line "いやがっている！"
	prompt

_VitaminStatRoseText::
	text_ram wcd6d
	text "の"
	line "@"
	text_ram wStringBuffer
	text "の　きそポイントが"
	cont "あがった！"
	prompt

_VitaminNoEffectText::
	text "つかっても"
	line "こうかが　ないよ。"
	prompt

_ThrewBaitText::
	text "<PLAYER>は"
	line "エサを　なげた！"
	done

_ThrewRockText::
	text "<PLAYER>は"
	line "いしを　なげた！"
	done

_PlayedFluteNoEffectText::
	text "ポケモンのふえを"
	line "ふいた！"

	para "うーん！"
	line "すてきな　ねいろ！"
	prompt

_FluteWokeUpText::
	text "ねむっていた　ポケモンが"
	line "みんな　めを　さました！"
	prompt

_PlayedFluteHadEffectText::
	text "<PLAYER>は"
	line "ポケモンのふえを　ふいた！@"
	text_end

_CoinCaseNumCoinsText::
	text "コインの　かず"
	line "@"
	text_bcd wPlayerCoins, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "まい"
	prompt

_ItemfinderFoundItemText::
	text "ダウジングマシンが"
	line "はんのうした！"
	cont "ちかくに　どうぐが　あるぞ！"
	prompt

_ItemfinderFoundNothingText::
	text "ダウジングマシンは"
	line "はんのうしない⋯"
	prompt

_RaisePPWhichTechniqueText::
	text "どの　わざの"
	line "ポイントを　ふやしますか？"
	done

_RestorePPWhichTechniqueText::
	text "どの　わざの"
	line "ポイントを　かいふくしますか？"
	done

_PPMaxedOutText::
	text_ram wStringBuffer
	text "の"
	line "ポイントは　もう　ふやせない！"
	prompt

_PPIncreasedText::
	text_ram wStringBuffer
	text "の"
	line "ポイントが　ふえた！"
	prompt

_PPRestoredText::
	text "ポイントが　かいふくした！"
	prompt

_BootedUpTMText::
	text "わざマシンを　きどうした！"
	prompt

_BootedUpHMText::
	text "ひでんマシンを　きどうした！"
	prompt

_TeachMachineMoveText::
	text "なかには"
	line "@"
	text_ram wStringBuffer
	text "が"
	cont "きろくされていた！"

	para "@"
	text_ram wStringBuffer
	text "を"
	line "ポケモンに　おぼえさせますか？"
	done

_MonCannotLearnMachineMoveText::
	text_ram wcd6d
	text "と"
	line "@"
	text_ram wStringBuffer
	text "は"
	cont "あいしょうが　わるかった！"

	para "@"
	text_ram wStringBuffer
	text "は"
	line "おぼえられない！"
	prompt

_ItemUseNotTimeText::
	text "オーキド『<PLAYER>！"
	line "こういうものには"
	cont "つかいどきが　あるのじゃ！』"
	prompt

_ItemUseNotYoursToUseText::
	text "それは　あなたの"
	line "ものでは　ありません！"
	prompt

_ItemUseNoEffectText::
	text "つかっても"
	line "こうかが　ないよ。"
	prompt

_ThrowBallAtTrainerMonText1::
	text "トレーナーに"
	line "ボールを　はじかれた！"
	prompt

_ThrowBallAtTrainerMonText2::
	text "ひとの　ものを"
	line "とったら　どろぼう！"
	prompt

_NoCyclingAllowedHereText::
	text "ここでは"
	next "じてんしゃに　のれません。"
	prompt

_NoSurfingHereText::
	text "ここでは"
	line "@"
	text_ram wcd6d
	text "で"
	cont "なみのりは　できない！"
	prompt

_BoxFullCannotThrowBallText::
	text "ボックスが　いっぱいなので"
	line "その　どうぐは"
	cont "つかえません！"
	prompt

_DontHavePokemonText::
	text "ポケモンを"
	line "もっていません！"
	prompt

_ItemUseText001::
	text "<PLAYER>は@"
	text_end

_ItemUseText002::
	text_ram wStringBuffer
	text "を　つかった！"
	done

_GotOnBicycleText1::
	text "<PLAYER>は@"
	text_end

_GotOnBicycleText2::
	text_ram wStringBuffer
	text "に　のった！"
	prompt

_GotOffBicycleText1::
	text "<PLAYER>は@"
	text_end

_GotOffBicycleText2::
	text_ram wStringBuffer
	text "から　おりた。"
	prompt

_ThrewAwayItemText::
	text "@"
	text_ram wcd6d
	text "を"
	line "すてた。"
	prompt

_IsItOKToTossItemText::
	text "@"
	text_ram wStringBuffer
	text "を"
	line "すてても　いいですか？"
	prompt

_TooImportantToTossText::
	text "それは　とても　たいせつな"
	line "ものです！　すてられません！"
	prompt

_TooImportantToDepositText::
	text "それは　とても　たいせつな"
	line "ものです！　あずけられません！"
	prompt

_AlreadyKnowsText::
	text_ram wcd6d
	text "は"
	line "もう　@"
	text_ram wStringBuffer
	text "を"
	cont "おぼえている！"
	prompt

_ConnectCableText::
	text "それじゃ　こんなふうに"
	line "ケーブルを　つないで！"
	prompt

_TradedForText::
	text "<PLAYER>は　@"
	text_ram wInGameTradeGiveMonName
	text "と"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "を"
	cont "こうかんした！@"
	text_end

_WannaTrade1Text::
	text "ぼく　@"
	text_ram wInGameTradeGiveMonName
	text "が"
	line "ほしいんだ！"

	para "ぼくの　@"
	text_ram wInGameTradeReceiveMonName
	text "と"
	line "こうかんしない？"
	done

_NoTrade1Text::
	text "えー！"
	line "しかたないなあ⋯"
	done

_WrongMon1Text::
	text "あれっ？　それ"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "じゃないよ！"

	para "てにいれたら"
	line "また　きてね！"
	done

_Thanks1Text::
	text "ありがとう！"
	done

_AfterTrade1Text::
	text "まえに　ぼくが　もってた"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "　いいでしょ？"
	done

_WannaTrade2Text::
	text "こんにちは！"
	line "あなたの　@"
	text_ram wInGameTradeGiveMonName
	text "と"

	para "わたしの　@"
	text_ram wInGameTradeReceiveMonName
	text "を"
	line "こうかんしませんか？"
	done

_NoTrade2Text::
	text "そう⋯"
	line "いやなら　しかたないわね。"
	done

_WrongMon2Text::
	text "あら？　これは"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "じゃないわ。"

	para "てにいれたら"
	line "わたしを　おもいだしてね。"
	done

_Thanks2Text::
	text "ありがとう！"
	done

_AfterTrade2Text::
	text "こんにちは！"
	line "もらった　@"
	text_ram wInGameTradeGiveMonName
	text "は"
	cont "とっても　すてきよ！"
	done

_WannaTrade3Text::
	text "やあ！　きみ"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "を　もってる？"

	para "おれの　@"
	text_ram wInGameTradeReceiveMonName
	text "と"
	line "こうかんしないか？"
	done

_NoTrade3Text::
	text "そいつは　ざんねんだ。"
	done

_WrongMon3Text::
	text "⋯これは"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "じゃないな。"

	para "てにいれたら"
	line "おれと　こうかんしてくれよ！"
	done

_Thanks3Text::
	text "ありがとな！"
	done

_AfterTrade3Text::
	text "まえに　おれが　もってた"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "は　げんきか？"

	para "もらった　@"
	text_ram wInGameTradeGiveMonName
	text "は"
	line "げんきに　してるぜ！"
	done

_NothingToCutText::
	text "ここには　きれるものが"
	line "なにもない！"
	prompt

_UsedCutText::
	text_ram wcd6d
	text "の"
	line "いあいぎり！"
	prompt
