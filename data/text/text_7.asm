_PokemonText::
	text "ポケモン！"
	done

_PokemartGreetingText::
	text "いらっしゃいませ！"
	next "なにに　いたしましょう？"
	done

_PokemonFaintedText::
	text_ram wcd6d
	text "は"
	line "たおれた！"
	done

_PlayerBlackedOutText::
	text "<PLAYER>の　てもとには"
	line "たたかえる　ポケモンが"
	cont "いない！"

	para "<PLAYER>は"
	line "めのまえが　まっくらに　なった！"
	prompt

_RepelWoreOffText::
	text "むしよけスプレーの"
	line "こうかが　きれた！"
	done

_RepelWoreOffUseAnotherText::
	text_ram wStringBuffer
	text "の"
	line "こうかが　きれた！"

	para "もうひとつ　つかいますか？"
	done

_PokemartBuyingGreetingText::
	text "ごゆっくり　どうぞ！"
	done

_PokemartTellBuyPriceText::
	text_ram wStringBuffer
	text "ですね？"
	line "ぜんぶで　@"
	text_bcd hMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円に"
	cont "なります。よろしいですか？"
	done

_PokemartBoughtItemText::
	text "はい　どうぞ！"
	line "まいど　ありがとう"
	cont "ございます！"
	prompt

_PokemartNotEnoughMoneyText::
	text "おかねが"
	line "たりない　ようです。"
	prompt

_PokemartItemBagFullText::
	text "これいじょう"
	line "どうぐを　もてません。"
	prompt

_PokemonSellingGreetingText::
	text "なにを　うって"
	line "いただけますか？"
	done

_PokemartTellSellPriceText::
	text "そうですね⋯"
	line "@"
	text_bcd hMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円で　いかがでしょう？"
	done

_PokemartItemBagEmptyText::
	text "うれるものを"
	line "なにも　もっていません。"
	prompt

_PokemartUnsellableItemText::
	text "それには　ねだんを"
	line "つけられません。"
	prompt

_PokemartThankYouText::
	text "まいど　ありがとう　ございます！"
	done

_PokemartAnythingElseText::
	text "ほかにも　なにか"
	line "ございますか？"
	done

_LearnedMove1Text::
	text_ram wLearnMoveMonName
	text "は"
	line "あたらしく　@"
	text_ram wStringBuffer
	text "を"
	cont "おぼえた！@"
	text_end

_WhichMoveToForgetText::
	text "どの　わざを"
	next "わすれさせますか？"
	done

_AbandonLearningText::
	text "それでは⋯　@"
	text_ram wStringBuffer
	text "を"
	line "おぼえるのを　あきらめますか？"
	done

_DidNotLearnText::
	text_ram wLearnMoveMonName
	text "は"
	line "@"
	text_ram wStringBuffer
	text "を"
	cont "おぼえずに　おわった！"
	prompt

_TryingToLearnText::
	text_ram wLearnMoveMonName
	text "は"
	line "あたらしく　@"
	text_ram wStringBuffer
	text "を"
	cont "おぼえたい⋯！"

	para "しかし　@"
	text_ram wLearnMoveMonName
	text "は"
	line "わざを　4つ　おぼえるので"
	cont "せいいっぱいだ！"

	para "@"
	text_ram wStringBuffer
	text "の　かわりに"
	line "ほかの　わざを"
	cont "わすれさせますか？"
	done

_OneTwoAndText::
	text "1　2の⋯@"
	text_end

_PoofText::
	text "　ポカン！@"
	text_end

_ForgotAndText::
	text_start
	para "@"
	text_ram wLearnMoveMonName
	text "は"
	line "@"
	text_ram wcd6d
	text "の"
	cont "つかいかたを　きれいに　わすれた！"

	para "そして⋯"
	prompt

_HMCantDeleteText::
	text "ひでんの　わざは"
	line "わすれさせられません！"
	prompt

_PokemonCenterWelcomeText::
	text "ポケモンセンターに"
	line "ようこそ！"

	para "ここでは　ポケモンの"
	line "たいりょくを"
	cont "かいふく　いたします！"
	prompt

_ShallWeHealYourPokemonText::
	text "あなたの　ポケモンを"
	line "やすませてあげますか？"
	done

_NeedYourPokemonText::
	text "それでは"
	line "おあずかり　いたします！"
	done

_TemPokemonOuNao::
	text "ポケモンを"
	line "もっていないようですね。"
	done

_PokemonFightingFitText::
	text "おまちどおさまでした！"
	line "おあずかりした　ポケモンは"
	cont "みんな　げんきに　なりました！"
	prompt

; _PokemonFightingFitShortText::
; 	text "Your #MON are"
; 	line "fighting fit!"
; 	done

_PokemonCenterFarewellText::
	text "またの　ごりようを"
	line "おまちしてます！"
	done

_LooksContentText::
	text "きもちよさそうに"
	line "ねむっている。"
	done

_CableClubNPCAreaReservedFor2FriendsLinkedByCableText::
	text "ここは"
	line "つうしんケーブルで"
	cont "つながった　ふたりの"
	cont "ための　ばしょです。"
	done

_CableClubNPCWelcomeText::
	text "ケーブルクラブへ"
	line "ようこそ！"
	done

_CableClubNPCPleaseApplyHereHaveToSaveText::
	text "こちらで　うけつけます。"

	para "つうしんの　まえに"
	line "レポートを　かかせて"
	cont "いただきます。"
	done
