_EnemyAppearedText::
	text_ram wEnemyMonNick
	text "が"
	line "あらわれた！"
	prompt

_TrainerWantsToFightText::
	text_ram wTrainerName
	text "が"
	line "しょうぶを　しかけてきた！"
	prompt

_UnveiledGhostText::
	text "シルフスコープで"
	line "ゆうれいの　しょうたいを"
	cont "みやぶった！"
	prompt

_GhostCantBeIDdText::
	text "だめだ！　ゆうれいの"
	line "しょうたいが　わからない！"
	prompt

_GoText::
	text "ゆけっ！　@"
	text_end

_DoItText::
	text "いってこい！　@"
	text_end

_GetmText::
	text "がんばれ！　@"
	text_end

_EnemysWeakText::
	text "あいては　よわっている！"
	line "チャンスだ！　@"
	text_end

_PlayerMon1Text::
	text_ram wBattleMonNick
	text "！"
	done

_PlayerMon2Text::
	text_ram wBattleMonNick
	text "　@"
	text_end

_EnoughText::
	text "もういい！@"
	text_end

_OKExclamationText::
	text "よくやった！@"
	text_end

_GoodText::
	text "いいぞ！@"
	text_end

_ComeBackText::
	text_start
	line "もどれ！"
	done

; money related
_PickUpPayDayMoneyText::
	text "<PLAYER>は"
	line "@"
	text_bcd wTotalPayDayMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円　ひろった！"
	prompt

_ClearSaveDataText::
	text "セーブデータを"
	line "すべて　けしますか？"
	done

_WhichFloorText::
	text "なんがいに"
	line "まいりますか？"
	done

_SleepingPikachuText1::
	text "へんじが　ない⋯"
	prompt

_PartyMenuNormalText::
	text "ポケモンを　えらんでください"
	done

_PartyMenuItemUseText::
	text "どの　ポケモンに"
	line "つかいますか？"
	done

_PartyMenuBattleText::
	text "どの　ポケモンを"
	line "だしますか？"
	done

_PartyMenuUseTMText::
	text "どの　ポケモンに"
	line "おぼえさせますか？"
	done

_PartyMenuSwapMonText::
	text "どこへ"
	line "いどうしますか？"
	done

_PotionText::
	text_ram wcd6d
	text "の　たいりょくが"
	line "@"
	text_decimal wHPBarHPDifference, 2, 3
	text "　かいふくした！"
	done

_AntidoteText::
	text_ram wcd6d
	text "の"
	line "どくは　きれいに　きえた！"
	done

_ParlyzHealText::
	text_ram wcd6d
	text "の"
	line "まひが　なおった！"
	done

_BurnHealText::
	text_ram wcd6d
	text "の"
	line "やけどが　なおった！"
	done

_IceHealText::
	text_ram wcd6d
	text "の"
	line "こおりが　とけた！"
	done

_AwakeningText::
	text_ram wcd6d
	text "は"
	line "めを　さました！"
	done

_FullHealText::
	text_ram wcd6d
	text "は"
	line "けんこうな　からだに　なった！"
	done

_ReviveText::
	text_ram wcd6d
	text "は"
	line "げんきを　とりもどした！"
	done

_RareCandyText::
	text_ram wcd6d
	text "の"
	line "レベルが　@"
	text_decimal wCurEnemyLVL, 1, 3
	text "に　あがった！@"
	text_end

_TurnedOnPC1Text::
	text "<PLAYER>は"
	line "パソコンの　スイッチを　いれた！"
	prompt

_AccessedBillsPCText::
	text "マサキの　パソコンに"
	line "アクセスした！"

	para "ポケモン　あずかり"
	line "システムを　よびだした！"
	prompt

_AccessedSomeonesPCText::
	text "だれかの　パソコンに"
	line "アクセスした！"

	para "ポケモン　あずかり"
	line "システムを　よびだした！"
	prompt

_AccessedMyPCText::
	text "じぶんの　パソコンに"
	line "アクセスした！"

	para "どうぐ　あずかり"
	line "システムを　よびだした！"
	prompt

_TurnedOnPC2Text::
	text "<PLAYER>は"
	line "パソコンの　スイッチを　いれた！"
	prompt

_WhatDoYouWantText::
	text "なにを　しますか？"
	done

_WhatToDepositText::
	text "なにを"
	line "あずけますか？"
	done

_DepositHowManyText::
	text "いくつ　あずけますか？"
	done

_ItemWasStoredText::
	text_ram wcd6d
	text "を"
	line "パソコンに　あずけた！"
	prompt

_NothingToDepositText::
	text "あずけられる　ものを"
	line "なにも　もっていません。"
	prompt

_NoRoomToStoreText::
	text "もう　これいじょう"
	line "あずけられません。"
	prompt

_WhatToWithdrawText::
	text "なにを"
	line "ひきだしますか？"
	done

_WithdrawHowManyText::
	text "いくつ　ひきだしますか？"
	done

_WithdrewItemText::
	text "@"
	text_ram wcd6d
	text "を"
	line "ひきだした！"
	prompt

_NothingStoredText::
	text "なにも"
	line "あずけていません。"
	prompt

_CantCarryMoreText::
	text "これいじょう"
	line "どうぐを　もてません。"
	prompt

_WhatToTossText::
	text "なにを"
	line "すてますか？"
	done

_TossHowManyText::
	text "いくつ　すてますか？"
	done

_AccessedHoFPCText::
	text "ポケモンリーグの"
	line "サイトに　アクセスした！"

	para "でんどういりの"
	line "きろくを　よびだした！"
	prompt

_SleepingPikachuText2::
	text "へんじが　ない⋯"
	prompt

_SwitchOnText::
	text "スイッチ　オン！"
	prompt

_WhatText::
	text "えっ？"
	done

_DepositWhichMonText::
	text "どの　ポケモンを"
	line "あずけますか？"
	done

_MonWasStoredText::
	text_ram wStringBuffer
	text "を"
	line "ボックス@"
	text_ram wBoxNumString
	text "に　あずけた！"
	prompt

_CantDepositLastMonText::
	text "さいごの　ポケモンは"
	line "あずけられません！"
	prompt

_BoxFullText::
	text "おっと！　この　ボックスは"
	line "ポケモンで　いっぱいです。"
	prompt

_MonIsTakenOutText::
	text_ram wStringBuffer
	text "を"
	line "つれだした！"
	cont "@"
	text_ram wStringBuffer
	text "を　てにいれた！"
	prompt

_NoMonText::
	text "あれっ？　ここには"
	line "ポケモンが　いません！"
	prompt

_CantTakeMonText::
	text "これいじょう"
	line "ポケモンを　つれて　いけません。"

	para "さきに　ポケモンを"
	line "あずけてください。"
	prompt

_PikachuUnhappyText::
	text_ram wcd6d
	text "は"
	line "いやそうな　かおを　している！"
	prompt

_ReleaseWhichMonText::
	text "どの　ポケモンを"
	line "にがしますか？"
	done

_OnceReleasedText::
	text "にがした　@"
	text_ram wStringBuffer
	text "とは"
	line "もう　あえなく　なります。"
	cont "よろしいですか？"
	done

_MonWasReleasedText::
	text_ram wStringBuffer
	text "を"
	line "そとに　にがしてあげた。"
	cont "ばいばい　@"
	text_ram wStringBuffer
	text "！"
	prompt

_RequireCoinCaseText::
	text "コインケースが"
	line "ひつようです！@"
	text_end

_ExchangeCoinsForPrizesText::
	text "おもちの　コインを"
	line "けいひんと　こうかんします。"
	prompt

_WhichPrizeText::
	text "どの　けいひんに"
	line "しますか？"
	done

_HereYouGoText::
	text "はい　どうぞ！@"
	text_end

_SoYouWantPrizeText::
	text "@"
	text_ram wcd6d
	text "で"
	line "よろしいですか？"
	done

_SorryNeedMoreCoinsText::
	text "もうしわけありません"
	line "コインが　たりません。@"
	text_end

_OopsYouDontHaveEnoughRoomText::
	text "おっと！　もう"
	line "もちきれないようです。@"
	text_end

_OhFineThenText::
	text "そうですか。@"
	text_end

_GetDexRatedText::
	text "ポケモンずかんを"
	line "ひょうか　してもらう？"
	done

_ClosedOaksPCText::
	text "オーキドはかせの"
	line "パソコンとの　せつぞくを　きった。@"
	text_end

_AccessedOaksPCText::
	text "オーキドはかせの"
	line "パソコンに　アクセスした！"

	para "ポケモンずかん"
	line "ひょうかシステムを　よびだした！"
	prompt

_ExpressionText::
	text "この　ひょうじょうは"
	line "@"
	text_decimal wExpressionNumber, 1, 2
	text "ばん　です。"
	prompt

_NotEnoughMemoryText::
	text "イエローの　メモリーが"
	line "たりません。"
	done

_OakSpeechText1::
	text "やあ　こんにちは！"
	line "ポケモンの　せかいへ"
	cont "ようこそ！"

	para "わたしの　なまえは　オーキド"
	line "みんなからは　ポケモン"
	cont "はかせと　よばれて　おるよ"
	prompt

_NormalModeText::
	text "これで　いいかな？"

	para "むかし　ながらの"
	line "ポケモンの　ルールだ"
	done

_HardModeText::
	text "これで　いいかな？"

	para "いれかえは　せずに　たたかう"
	line "せんとうちゅう　どうぐは"
	cont "つかえない"
	cont "ジムごとに　レベルの"
	cont "じょうげんが　あるぞ"
	done

_OakSpeechText2A::
	text "この　せかいには"
	line "ポケットモンスター"
	cont "ちぢめて　ポケモンと"
	cont "よばれる　いきもの　たちが@"
	text_end

_OakSpeechText2B::
	text $51,"いたるところに　すんでいる！"

	para "ひとは　ポケモンを"
	line "ペットに　したり"
	cont "しょうぶに　つかったり"
	cont "している⋯"

	para "そして⋯"

	para "わたしは　この　ポケモンの"
	line "けんきゅうを　してる　という"
	cont "わけだ"
	prompt

_IntroducePlayerText::
	text "では　はじめに"
	line "きみの　なまえを　おしえてくれ！"
	prompt

_IntroduceRivalText::
	text "こいつは　わしの　まごだ"
	line "きみの　おさななじみであり"
	cont "ライバル　である"

	para "⋯えーと？"
	line "なまえは　なんて　いったかな？"
	prompt

_OakSpeechText3::
	text "<PLAYER>！"

	para "いよいよ　これから"
	line "きみの　ものがたりの"
	cont "はじまりだ！"

	para "ゆめと　ぼうけんと！"
	line "ポケットモンスターの　せかいへ！"
	cont "レッツ　ゴー！"
	done

_DoYouWantToNicknameText::
	text "@"
	text_ram wcd6d
	text "に"
	line "ニックネームを　つけますか？"
	done

_YourNameIsText::
	text "ふむ⋯"
	line "<PLAYER>　と　いうんだな！"
	prompt

_HisNameIsText::
	text "そうだ　そうだ！"
	line "おもいだしたぞ！"
	cont "<RIVAL>　という　なまえだ！"
	prompt

_WillBeTradedText::
	text_ram wNameOfPlayerMonToBeTraded
	text "と"
	line "@"
	text_ram wcd6d
	text "を"
	cont "こうかんします。"
	done

_Colosseum3MonsText::
	text "たたかうには　ポケモンが"
	line "3ひき　ひつようです！"
	prompt

_ColosseumMewText::
	text "ざんねんですが　ミュウは"
	line "さんか　できません！"
	prompt

_ColosseumDifferentMonsText::
	text "ポケモンは　すべて"
	line "ちがう　しゅるいに　してください！"
	prompt

_ColosseumMaxL55Text::
	text "レベル55を　こえる"
	line "ポケモンは　だせません！"
	prompt

_ColosseumMinL50Text::
	text "ポケモンは　すべて"
	line "レベル50いじょうに　してください！"
	prompt

_ColosseumTotalL155Text::
	text "レベルの　ごうけいが"
	line "155を　こえています！"
	prompt

_ColosseumMaxL30Text::
	text "レベル30を　こえる"
	line "ポケモンは　だせません！"
	prompt

_ColosseumMinL25Text::
	text "ポケモンは　すべて"
	line "レベル25いじょうに　してください！"
	prompt

_ColosseumTotalL80Text::
	text "レベルの　ごうけいが"
	line "80を　こえています！"
	prompt

_ColosseumMaxL20Text::
	text "レベル20を　こえる"
	line "ポケモンは　だせません！"
	prompt

_ColosseumMinL15Text::
	text "ポケモンは　すべて"
	line "レベル15いじょうに　してください！"
	prompt

_ColosseumTotalL50Text::
	text "レベルの　ごうけいが"
	line "50を　こえています！"
	prompt

_ColosseumHeightText::
	text_ram wcd6d
	text "は"
	line "たかさが　2メートルを　こえている！"
	prompt

_ColosseumWeightText::
	text_ram wcd6d
	text "は"
	line "おもさが　20キロを　こえている！"
	prompt

_ColosseumEvolvedText::
	text_ram wcd6d
	text "は"
	line "しんかした　ポケモンです！"
	prompt

_ColosseumIneligibleText::
	text "あいての　ポケモンが"
	line "じょうけんに　あいません。"
	prompt

_ColosseumWhereToText::
	text "どちらへ"
	line "いきますか？"
	done

_ColosseumPleaseWaitText::
	text "しょうしょう"
	line "おまちください。"
	done

_ColosseumCanceledText::
	text "つうしんを"
	line "ちゅうししました。"
	done

_ColosseumVersionText::
	text "ゲームの　バージョンが"
	line "あっていません。"
	prompt

_TextIDErrorText::
	text_decimal hSpriteIndexOrTextID, 1, 2
	text "　エラー"
	done

_ContCharText::
	text "<_CONT>@"
	text_end

_NoPokemonText::
	text "ここには"
	line "ポケモンが　いません！"
	prompt
