_AIBattleWithdrawText::
	text_ram wTrainerName
	text "は"
	line "@"
	text_ram wEnemyMonNick
	text "を　ひっこめた！"
	prompt

_AIBattleUseItemText::
	text_ram wTrainerName
	text "は"
	line "@"
	text_ram wEnemyMonNick
	text "に"
	cont "@"
	text_ram wcd6d
	text "を　つかった！"
	prompt

_BoxFullDebugText::
	text "ボックスが"
	line "いっぱいです！"
	done

_BoxWillBeClearedText::
	text "ボックスを"
	line "からに　します。"
	done

_TradeWentToText::
	text_ram wStringBuffer
	text "は"
	line "@"
	text_ram wLinkEnemyTrainerName
	text "の　もとへ。"
	done

_TradeForText::
	text "<PLAYER>の"
	line "@"
	text_ram wStringBuffer
	text "と　ひきかえに"
	done

_TradeSendsText::
	text_ram wLinkEnemyTrainerName
	text "から"
	line "@"
	text_ram wcd6d
	text "が　おくられる。"
	done

_TradeWavesFarewellText::
	text_ram wLinkEnemyTrainerName
	text "が"
	line "てを　ふって　みおくる"
	done

_TradeTransferredText::
	text_ram wcd6d
	text "が"
	line "てんそう　される。"
	done

_TradeTakeCareText::
	text "@"
	text_ram wcd6d
	text "を"
	line "だいじに　してね。"
	done

_TradeWillTradeText::
	text_ram wLinkEnemyTrainerName
	text "は"
	line "@"
	text_ram wcd6d
	text "を"
	done

_TradeforText::
	text "<PLAYER>の　@"
	text_ram wStringBuffer
	text "と"
	line "こうかん　します。"
	done

_PlaySlotMachineText::
	text "スロットマシンだ！"
	line "あそんで　みる？"
	done

_OutOfCoinsSlotMachineText::
	text "ああ！"
	line "コインが　なくなった！"
	done

_BetHowManySlotMachineText::
	text "コインを　なんまい"
	line "かける？"
	done

_StartSlotMachineText::
	text "スタート！"
	done

_NotEnoughCoinsSlotMachineText::
	text "コインが"
	line "たりない！"
	prompt

_OneMoreGoSlotMachineText::
	text "もう　いっかい"
	line "やる？"
	done

_LinedUpText::
	text "が　そろった！"
	line "コイン　@"
	text_ram wStringBuffer
	text "まい　ゲット！"
	done

_NotThisTimeText::
	text "ざんねん！"
	prompt

_YeahText::
	text "やった！@"
	text_end

_DexSeenOwnedText::
	text "みつけた　かず　　@"
	text_decimal wDexRatingNumMonsSeen, 1, 3
	text_start
	line "つかまえた　かず　@"
	text_decimal wDexRatingNumMonsOwned, 1, 3
	text_end

_DexRatingText::
	text "ずかんの　ひょうか⋯"
	done

_GymStatueText1::
	text_ram wGymCityName
	text_start
	line "ポケモンジム"
	cont "リーダー　@"
	text_ram wGymLeaderName
	text_start

	para "しょうりした"
	line "トレーナー"
	cont "<RIVAL>"
	done

_GymStatueText2::
	text_ram wGymCityName
	text_start
	line "ポケモンジム"
	cont "リーダー　@"
	text_ram wGymLeaderName
	text_start

	para "しょうりした"
	line "トレーナー"
	cont "<RIVAL>"
	cont "<PLAYER>"
	done

_ViridianCityPokecenterGuyText::
	text "ポケモンセンターは"
	line "つかれたり　きずついたり"
	cont "ひんしに　なった"
	cont "ポケモンを　なおすよ！"
	done

_PewterCityPokecenterGuyText::
	text "ふわあ⋯"

	para "プリンが　うたうと"
	line "ポケモンが"
	cont "ねむく　なって⋯"

	para "⋯わたしも⋯"
	line "ぐう⋯"
	done

_CeruleanPokecenterGuyText::
	text "マサキは"
	line "ポケモンを　たくさん"
	cont "もってるんだ！"

	para "めずらしい　ポケモンも"
	line "あつめてるよ！"
	done

_LavenderPokecenterGuyText::
	text "カラカラって"
	line "ほねを　かぶってるだろ？"

	para "あれ　たかく"
	line "うれるらしいぜ！"
	done

_MtMoonPokecenterBenchGuyText::
	text "ポケモンが"
	line "ふえすぎたら"
	cont "パソコンに"
	cont "あずけると　いいよ！"
	done

_RockTunnelPokecenterGuyText::
	text "シオンタウンには"
	line "ゆうれいが　でるって"
	cont "きいたよ！"
	done

_UnusedBenchGuyText1::
	text "ポケモンを"
	line "つかまえて　みたいなあ。"
	done

_UnusedBenchGuyText2::
	text "あそびすぎて"
	line "つかれたよ⋯"
	done

_UnusedBenchGuyText3::
	text "シルフの　しはいにんが"
	line "サファリゾーンに"
	cont "かくれてるらしい。"
	done

_VermilionPokecenterGuyText::
	text "たしかに　レベルが"
	line "たかい　ポケモンの"
	cont "ほうが　つよい⋯"

	para "でも　どの　ポケモンにも"
	line "にがてな　タイプが"
	cont "あるんだ。"

	para "だから　どんな　あいてにも"
	line "つよい　ポケモンなんて"
	cont "いないのさ。"
	done

_CeladonCityPokecenterGuyText::
	text "じてんしゃが　あったら"
	line "サイクリングロードに"
	cont "いくのになあ！"
	done

_FuchsiaCityPokecenterGuyText::
	text "ポケモンを　しらべるなら"
	line "サファリゾーンに"
	cont "いって　みな。"

	para "めずらしい　ポケモンが"
	line "いっぱい　いるよ。"
	done

_CinnabarPokecenterGuyText::
	text "しんかを　とめても"
	line "ポケモンは"
	cont "わざを　おぼえられる。"

	para "あたらしい　わざを"
	line "おぼえるまで"
	cont "しんかを　まっても"
	cont "いいんだ。"
	done

_SaffronCityPokecenterGuyText1::
	text "してんのうが　きて"
	line "ロケットだんを"
	cont "やっつけて　くれたら"
	cont "いいのになあ！"
	done

_SaffronCityPokecenterGuyText2::
	text "ロケットだんが"
	line "いなくなった！"
	cont "これで　また　あんしんして"
	cont "でかけられる！"
	done

_CeladonCityHotelText::
	text "ねえちゃんに"
	line "りょこうに"
	cont "つれてきて　もらったの！"
	done

_BookcaseText::
	text "ポケモンの　ほんが"
	line "ぎっしり　つまってる！"
	done

_NewBicycleText::
	text "ピカピカの"
	line "あたらしい　じてんしゃだ！"
	done

_PushStartText::
	text "スタートボタンで"
	line "メニューが　ひらく！"
	done

_SaveOptionText::
	text "レポートは"
	line "メニューの　なかに"
	cont "ある！"
	done

_StrengthsAndWeaknessesText::
	text "ポケモンの　タイプには"
	line "それぞれ　とくいな"
	cont "あいてと　にがてな"
	cont "あいてが　いる。"
	done

_TimesUpText::
	text "アナウンス『ピンポーン！"

	para "じかん　ぎれです！』"
	prompt

_GameOverText::
	text "アナウンス『サファリ"
	line "ゲーム　しゅうりょう"
	cont "です！』"
	done

_CinnabarGymQuizDummyIntroText::
	text "ポケモン　クイズ！"

	para "せいかい　すれば"
	line "つぎの　へやへの"
	cont "とびらが　ひらく！"

	para "まちがえたら"
	line "トレーナーと"
	cont "しょうぶだ！"

	para "ジムリーダー　まで"
	line "ポケモンの　ちからを"
	cont "とっておきたいなら⋯"

	para "せいかい　しろ！"
	line "では　いくぞ！"
	prompt

_CinnabarGymQuizIntroText::
	text "ポケモン　クイズ！"

	para "せいかい　すれば"
	line "つぎの　へやへの"
	cont "とびらが　ひらく！"

	para "まちがえたら"
	line "みちを　ふさぐ"
	cont "トレーナーと"
	cont "しょうぶだ！"

	para "ジムリーダー　まで"
	line "ポケモンの　ちからを"
	cont "とっておきたいなら⋯"

	para "せいかい　しろ！"
	line "では　いくぞ！"
	para ""
	done

_CinnabarGymQuizShortIntroText::
	text "ポケモン　クイズ！"

	line "うでだめしだ！"
	para ""
	done

_CinnabarQuizQuestionsText1::
	text "キャタピーは"
	line "バタフリーに"
	cont "しんか　する？"
	done

_CinnabarQuizQuestionsText2::
	text "ポケモンリーグ"
	line "こうにんの　バッジは"
	cont "ぜんぶで　9こ？"
	done

_CinnabarQuizQuestionsText3::
	text "ニョロモは"
	line "3かい　しんか　する？"
	done

_CinnabarQuizQuestionsText4::
	text "でんきの　わざは"
	line "じめんタイプの"
	cont "ポケモンに"
	cont "こうかが　ある？"
	done

_CinnabarQuizQuestionsText5::
	text "おなじ　しゅるいで"
	line "おなじ　レベルでも"
	cont "ポケモンの"
	cont "のうりょくは　ちがう？"
	done

_CinnabarQuizQuestionsText6::
	text "わざマシン28は"
	line "はかあらし？"
	done

_CinnabarGymQuizCorrectText::
	text "だいせいかい！"

	para "さあ　とおれ！@"
	text_end

_CinnabarGymQuizIncorrectText::
	text "ざんねん！"
	line "ふせいかい！"
	prompt

_MagazinesText::
	text "ポケモンの　ざっし！"

	para "ポケモンの　ノート！"

	para "ポケモンの　グラフ！"
	done

_BillsHouseMonitorText::
	text "パソコンの　がめんに"
	line "てんそうマシンと"
	cont "でている。"
	done

_BillsHouseInitiatedText::
	text "<PLAYER>は"
	line "てんそうマシンの"
	cont "ぶんりそうちを"
	cont "うごかした！@"
	text_end

_BillsHousePokemonListText1::
	text "マサキの"
	line "おきにいり　ポケモン！"
	prompt

_BillsHousePokemonListText2::
	text "どの　ポケモンを"
	line "みる？"
	done

_OakLabEmailText::
	text "メールが"
	line "とどいている！"

	para "⋯"

	para "ポケモントレーナーの"
	line "みなさんへ！"

	para "ポケモンリーグの"
	line "トップトレーナーが"
	cont "ちょうせんしゃを"
	cont "まっています！"

	para "じまんの　ポケモンで"
	line "トレーナーとしての"
	cont "うでを"
	cont "ためして　ください！"

	para "ポケモンリーグ"
	line "セキエイこうげん"

	para "ついしん"
	line "オーキドはかせ"
	cont "ぜひ　おこしを！"
	cont "⋯"
	done

_GameCornerCoinCaseText::
	text "コインケースが"
	line "ひつようです！"
	done

_GameCornerNoCoinsText::
	text "コインを"
	line "もっていない！"
	done

_GameCornerOutOfOrderText::
	text "こしょうちゅう"
	line "こわれている。"
	done

_GameCornerOutToLunchText::
	text "ひるやすみ　ちゅう"
	line "よやく　されている。"
	done

_GameCornerSomeonesKeysText::
	text "だれかの　カギだ！"
	line "もどって　くるらしい。"
	done

_JustAMomentText::
	text "ちょっと　まってね。"
	done

TMNotebookText::
	text "わざマシンの"
	line "パンフレットだ。"

	para "⋯"

	para "わざマシンは"
	line "ぜんぶで　50しゅるい。"

	para "ほかに　なんども"
	line "つかえる　ひでんマシンが"
	cont "5しゅるい　あります。"

	para "シルフカンパニー@"
	text_end

_TurnPageText::
	text "ページを　めくる？"
	done

_ViridianSchoolNotebookText5::
	text "おんなのこ『ちょっと！"
	line "ノート　みないでよ！』@"
	text_end

_ViridianSchoolNotebookText1::
	text "ノートを　みた！"

	para "1ページめ⋯"

	para "モンスターボールは"
	line "ポケモンを"
	cont "つかまえる　どうぐ。"

	para "ポケモンは"
	line "6ぴきまで"
	cont "つれて　あるける。"

	para "ポケモンを　そだてて"
	line "たたかわせる　ひとを"
	cont "ポケモントレーナーと"
	cont "いう。"
	prompt

_ViridianSchoolNotebookText2::
	text "2ページめ⋯"

	para "げんきな　ポケモンは"
	line "つかまえにくいので"
	cont "まず　よわらせよう！"

	para "どくや　やけどなども"
	line "こうかてき！"
	prompt

_ViridianSchoolNotebookText3::
	text "3ページめ⋯"

	para "ポケモントレーナーは"
	line "ポケモンしょうぶの"
	cont "あいてを　さがす。"

	para "ポケモンジムでは"
	line "いつも　しょうぶが"
	cont "おこなわれている。"
	prompt

_ViridianSchoolNotebookText4::
	text "4ページめ⋯"

	para "ポケモントレーナーの"
	line "もくひょうは"
	cont "8にんの"
	cont "ジムリーダーに"
	cont "かつこと。"

	para "そうすれば"
	line "ちょうせんできる⋯"

	para "ポケモンリーグの"
	line "してんのうに！"
	prompt

_EnemiesOnEverySideText::
	text "しほう　はっぽう"
	line "てきだらけ！"
	done

_WhatGoesAroundComesAroundText::
	text "いんがおうほう！"
	done

_FightingDojoText::
	text "かくとう　どうじょう"
	done

_IndigoPlateauHQText::
	text "セキエイこうげん"
	line "ポケモンリーグ　ほんぶ"
	done

_RedBedroomSNESText::
	text "<PLAYER>は"
	line "ゲームで　あそんだ！"
	cont "⋯よし！"
	cont "そろそろ　でかけよう！"
	done

_Route15UpstairsBinocularsText::
	text "そうがんきょうを"
	line "のぞいた⋯"

	para "おおきく　かがやく"
	line "とりが　うみの　ほうへ"
	cont "とんでいく。"
	done

_AerodactylFossilText::
	text "プテラの　かせき"
	line "げんしてきで"
	cont "めずらしい　ポケモン。"
	done

_KabutopsFossilText::
	text "カブトプスの　かせき"
	line "げんしてきで"
	cont "めずらしい　ポケモン。"
	done

_FanClubPicture1Text::
	text "わたしの　かわいい"
	line "ギャロップ。"
	done

_FanClubPicture2Text::
	text "わたしの　だいすきな"
	line "オニドリル。"
	done

_LinkCableHelpText1::
	text "トレーナー　こころえ"

	para "つうしんケーブルの"
	line "つかいかた"
	prompt

_LinkCableHelpText2::
	text "どの　こうもくを"
	line "よむ？"
	done

_LinkCableInfoText1::
	text "ゲームボーイどうしを"
	line "つうしんケーブルで"
	cont "つないだら"
	cont "ポケモンセンターの"
	cont "みぎがわの"
	cont "うけつけに"
	cont "はなしかけよう。"
	prompt

_LinkCableInfoText2::
	text "コロシアムでは"
	line "ともだちと"
	cont "たいせん　できる。"
	prompt

_LinkCableInfoText3::
	text "トレードセンターでは"
	line "ポケモンを"
	cont "こうかん　できる。"
	prompt

_ViridianSchoolBlackboardText1::
	text "こくばんには"
	line "せんとうちゅうの"
	cont "じょうたいいじょうに"
	cont "ついて　かいてある。"
	prompt

_ViridianSchoolBlackboardText2::
	text "どの　こうもくを"
	line "よむ？"
	done

_ViridianBlackboardSleepText::
	text "ねむっている"
	line "ポケモンは"
	cont "こうげき　できない！"

	para "せんとうが　おわっても"
	line "ねむった　ままだ。"

	para "ねむけざましで"
	line "めを　さまそう！"
	prompt

_ViridianBlackboardPoisonText::
	text "どくを　うけると"
	line "たいりょくが"
	cont "どんどん　へっていく。"

	para "せんとうが　おわっても"
	line "どくは　のこる。"

	para "どくけしで"
	line "なおそう！"
	prompt

_ViridianBlackboardPrlzText::
	text "まひすると"
	line "わざが"
	cont "でない　ことがある！"

	para "せんとうが　おわっても"
	line "まひは　のこる。"

	para "まひなおしで"
	line "なおそう！"
	prompt

_ViridianBlackboardBurnText::
	text "やけどすると"
	line "こうげきりょくが　さがる。"

	para "さらに　すこしずつ"
	line "ダメージを　うける。"

	para "せんとうが　おわっても"
	line "やけどは　のこる。"

	para "やけどなおしで"
	line "なおそう！"
	prompt

_ViridianBlackboardFrozenText::
	text "こおると"
	line "ポケモンは"
	cont "まったく　うごけない！"

	para "せんとうが　おわっても"
	line "こおった　ままだ。"

	para "こおりなおしで"
	line "とかそう！"
	prompt

_VermilionGymTrashText::
	text "ゴミばこには"
	line "ゴミしか　ない。"
	done

_VermilionGymTrashSuccessText1::
	text "あっ！　ゴミの"
	line "したに　スイッチが"
	cont "ある！"
	cont "おしてみよう！"

	para "1つめの　でんきロックが"
	line "はずれた！@"
	text_end

_VermilionGymTrashSuccessText2::
	text "あっ！　ゴミの"
	line "したに　もうひとつ"
	cont "スイッチが　ある！"
	cont "おしてみよう！"
	prompt

_VermilionGymTrashSuccessText3::
	text "2つめの　でんきロックが"
	line "はずれた！"

	para "でんどうの　とびらが"
	line "ひらいた！@"
	text_end

_VermilionGymTrashFailText::
	text "ざんねん！"
	line "ゴミしか　ない。@"
	text_end

_FoundHiddenItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wcd6d
	text "を"
	cont "みつけた！@"
	text_end

_HiddenItemBagFullText::
	text "しかし　<PLAYER>は"
	line "もう　どうぐを"
	cont "もてない！"
	done

_FoundHiddenCoinsText::
	text "<PLAYER>は"
	line "コインを　@"
	text_bcd hCoins, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "まい"
	cont "みつけた！@"
	text_end

_FoundHiddenCoins2Text::
	text "<PLAYER>は"
	line "コインを　@"
	text_bcd hCoins, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "まい"
	cont "みつけた！@"
	text_end

_DroppedHiddenCoinsText::
	text_start
	para "おっと！　コインを"
	line "すこし　おとした！"
	done

_IndigoPlateauStatuesText1::
	text "セキエイこうげん"
	prompt

_IndigoPlateauStatuesText2::
	text "トレーナーの"
	line "さいしゅう　もくひょう！"
	cont "ポケモンリーグ　ほんぶ"
	done

_IndigoPlateauStatuesText3::
	text "ポケモンの"
	line "さいこう　けんい"
	cont "ポケモンリーグ　ほんぶ"
	done

_PokemonBooksText::
	text "ポケモンの　ほんが"
	line "ぎっしり　つまってる！"
	done

_DiglettSculptureText::
	text "ディグダの"
	line "ちょうこくだ。"
	done

_ElevatorText::
	text "エレベーターだ。"
	done

_TownMapText::
	text "タウンマップだ。@"
	text_end

_PokemonStuffText::
	text "わあ！　ポケモン"
	line "グッズが　いっぱい！"
	done

_OutOfSafariBallsText::
	text "アナウンス『ピンポーン！"

	para "サファリボールが"
	line "なくなりました！』"
	prompt

_WildRanText::
	text "やせいの　@"
	text_ram wEnemyMonNick
	text "は"
	line "にげだした！"
	prompt

_EnemyRanText::
	text "てきの　@"
	text_ram wEnemyMonNick
	text "は"
	line "にげだした！"
	prompt

_HurtByPoisonText::
	text "<USER>は"
	line "どくの　ダメージを　うけた！"
	prompt

_HurtByBurnText::
	text "<USER>は"
	line "やけどの　ダメージを　うけた！"
	prompt

_HurtByLeechSeedText::
	text "やどりぎが　<USER>の"
	line "たいりょくを　うばう！"
	prompt

_EnemyMonFaintedText::
	text "てきの　@"
	text_ram wEnemyMonNick
	text "は"
	line "たおれた！"
	prompt

_MoneyForWinningText::
	text "<PLAYER>は　しょうきんとして"
	line "@"
	text_bcd wAmountMoneyWon, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円　てにいれた！"
	prompt

_TrainerDefeatedText::
	text "<PLAYER>は"
	line "@"
	text_ram wTrainerName
	text "に　かった！"
	prompt

_PlayerMonFaintedText::
	text_ram wBattleMonNick
	text "は"
	line "たおれた！"
	prompt

_UseNextMonText::
	text "つぎの　ポケモンを　つかいますか？"
	done

_Rival1WinText::
	text "<RIVAL>『やったぜ！"
	line "おれって　すごくない？』"
	prompt

_PlayerBlackedOutText2::
	text "<PLAYER>の　てもとには"
	line "たたかえる　ポケモンが"
	cont "いない！"

	para "<PLAYER>は"
	line "めのまえが　まっくらに　なった！"
	prompt

_LinkBattleLostText::
	text "<PLAYER>は"
	line "@"
	text_ram wTrainerName
	text "に　まけた！"
	prompt

_TrainerAboutToUseText::
	text_ram wTrainerName
	text "は"
	line "@"
	text_ram wEnemyMonNick
	text "を　くりだそうと"
	cont "している！"

	para "<PLAYER>も　ポケモンを"
	line "いれかえますか？"
	done

_TrainerSentOutText::
	text_ram wTrainerName
	text "は"
	line "@"
	text_ram wEnemyMonNick
	text "を　くりだした！"
	done

_NoWillText::
	text "たたかう　きりょくが　ない！"
	prompt

_CantEscapeText::
	text "にげられない！"
	prompt

_NoRunningText::
	text "だめだ！"
	line "トレーナーとの　しょうぶから"
	cont "にげることは　できない！"
	prompt

_GotAwayText::
	text "うまく　にげきれた！"
	prompt

_RunAwayText::
	text "いそいで　にげろ！"
	prompt

_ItemsCantBeUsedHereText::
	text "ここでは　どうぐを"
	line "つかうことが　できない！"
	prompt

_AlreadyOutText::
	text_ram wBattleMonNick
	text "は"
	line "もう　でている！"
	prompt

_MoveNoPPText::
	text "わざの　のこりポイントが　ない！"
	prompt

_MoveDisabledText::
	text "その　わざは"
	line "ふうじられている！"
	prompt

_NoMovesLeftText::
	text_ram wBattleMonNick
	text "は"
	line "だせる　わざが　ない！"
	done

_MultiHitText::
	text "てきに　@"
	text_decimal wPlayerNumHits, 1, 1
	text "かい　あたった！"
	prompt

_ScaredText::
	text_ram wBattleMonNick
	text "は　こわくて"
	line "うごけない！"
	prompt

_GetOutText::
	text "ゆうれい『でていけ⋯"
	line "でていけ⋯』"
	prompt

_FastAsleepText::
	text "<USER>は"
	line "ぐうぐう　ねむっている！"
	prompt

_WokeUpText::
	text "<USER>は"
	line "めを　さました！"
	prompt

_IsFrozenText::
	text "<USER>は"
	line "こおって　しまって　うごけない！"
	prompt

_FullyParalyzedText::
	text "<USER>は"
	line "からだが　しびれて　うごけない！"
	prompt

_FlinchedText::
	text "<USER>は"
	line "ひるんだ！"
	prompt

_MustRechargeText::
	text "<USER>は"
	line "はんどうで　うごけない！"
	prompt

_DisabledNoMoreText::
	text "<USER>の"
	line "かなしばりが　とけた！"
	prompt

_IsConfusedText::
	text "<USER>は"
	line "こんらんしている！"
	prompt

_HurtItselfText::
	text "わけも　わからず"
	line "じぶんを　こうげきした！"
	prompt

_ConfusedNoMoreText::
	text "<USER>の"
	line "こんらんが　とけた！"
	prompt

_SavingEnergyText::
	text "<USER>は"
	line "がまんしている！"
	prompt

_UnleashedEnergyText::
	text "<USER>の"
	line "がまんが　とかれた！"
	prompt

_ThrashingAboutText::
	text "<USER>は"
	line "あばれている！"
	done

_AttackContinuesText::
	text "<USER>の"
	line "こうげきは　まだ　つづいている！"
	done

_CantMoveText::
	text "<USER>は"
	line "うごけない！"
	prompt

_MoveIsDisabledText::
	text "<USER>は　かなしばりで"
	line "@"
	text_ram wcd6d
	text "が　だせない！"
	prompt

_MonName1Text::
	text "<USER>の@"
	text_end

_UsedText::
	text_start
	line "@"
	text_end

_InsteadText::
	text "かってな　@"
	text_end

_MoveNameText::
	text_ram wStringBuffer
	text "@"

_ExclamationPointText::
	text "！"
	done

_AttackMissedText::
	text "<USER>の"
	line "こうげきは　はずれた！"
	prompt

_KeptGoingAndCrashedText::
	text "<USER>は"
	line "いきおいあまって"
	cont "じめんに　ぶつかった！"
	prompt

_UnaffectedText::
	text "<TARGET>には"
	line "こうかが　ないようだ⋯"
	prompt

_DoesntAffectMonText::
	text "<TARGET>には"
	line "こうかが　ないみたいだ⋯"
	prompt

_CriticalHitText::
	text "きゅうしょに　あたった！"
	prompt

_OHKOText::
	text "いちげき　ひっさつ！"
	prompt

_LoafingAroundText::
	text_ram wBattleMonNick
	text "は"
	line "なまけている。"
	prompt

_BeganToNapText::
	text_ram wBattleMonNick
	text "は"
	line "ひるねを　はじめた！"
	prompt

_WontObeyText::
	text_ram wBattleMonNick
	text "は"
	line "いうことを　きかない！"
	prompt

_TurnedAwayText::
	text_ram wBattleMonNick
	text "は"
	line "そっぽを　むいた！"
	prompt

_IgnoredOrdersText::
	text_ram wBattleMonNick
	text "は"
	line "めいれいを　むしした！"
	prompt

_SubstituteTookDamageText::
	text "<TARGET>の　かわりに"
	line "みがわりが　こうげきを　うけた！"
	prompt

_SubstituteBrokeText::
	text "<TARGET>の"
	line "みがわりは　きえてしまった！"
	prompt

_BuildingRageText::
	text "<USER>の"
	line "いかりの　ボルテージが　あがる！"
	prompt

_MirrorMoveFailedText::
	text "しかし　オウムがえしは"
	next "しっぱいした！"
	prompt

_HitXTimesText::
	text_decimal wEnemyNumHits, 1, 1
	text "かい　あたった！"
	prompt

_GainedText::
	text_ram wcd6d
	text "は"
	line "@"
	text_end

_WithExpAllText::
	text "てもちの　ポケモンは"
	line "@"
	text_end

_BoostedText::
	text "おおめに"
	cont "@"
	text_end

_ExpPointsText::
	text_decimal wExpAmountGained, 2, 4
	text "　けいけんちを　もらった！"
	prompt

_GrewLevelText::
	text_ram wcd6d
	text "は"
	line "レベル　@"
	text_decimal wCurEnemyLVL, 1, 3
	text "に　あがった！@"
	text_end

_SuperEffectiveText::
	text "こうかは　ばつぐんだ！"
	prompt

_NotVeryEffectiveText::
	text "こうかは　いまひとつの　ようだ⋯"
	prompt

_SafariZoneEatingText::
	text "やせいの　@"
	text_ram wEnemyMonNick
	text "は"
	line "エサを　たべている！"
	prompt

_SafariZoneAngryText::
	text "やせいの　@"
	text_ram wEnemyMonNick
	text "は"
	line "おこっている！"
	prompt

_WildMonAppearedText::
	text "あっ！　やせいの"
	line "@"
	text_ram wEnemyMonNick
	text "が　とびだしてきた！"
	prompt

_HookedMonAttackedText::
	text "つりあげた"
	line "@"
	text_ram wEnemyMonNick
	text "が"
	cont "おそいかかってきた！"
	prompt

_DifficultyText::
    text "むずかしさを　えらんでね"
    done

_AreYouSureText::
	text "これで　いいかな？"
	done

_BoyGirlText::
    text "きみは　おとこのこ？"
    line "それとも　おんなのこ？"
    done