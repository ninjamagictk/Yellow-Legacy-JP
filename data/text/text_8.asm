_CableClubNPCPleaseWaitText::
	text "しょうしょう"
	line "おまち　ください。@"
	text_end

_CableClubNPCLinkClosedBecauseOfInactivityText::
	vc_patch Change_link_closed_inactivity_message
IF DEF(_YELLOW_VC)
	text "また　どうぞ！"
	done
	text_start
	text "しなかったので"
	cont "つうしんを　きりました。"
ELSE
	text "しばらく　そうさが"
	line "なかったので"
	cont "つうしんを　きりました。"
ENDC
	vc_patch_end

	para "ともだちと"
	line "れんらくを　とって"
	cont "また　きてください！"
	done

_CableClubNPCPleaseComeAgainText::
	text "また　どうぞ！"
	done

_CableClubNPCMakingPreparationsText::
	text "ただいま"
	line "じゅんび　ちゅうです。"
	cont "おまち　ください。"
	done

_FlashLightsAreaText::
	text "まばゆい　フラッシュが"
	line "あたりを　てらした！"
	prompt

_WarpToLastPokemonCenterText::
	text "さいごに　よった"
	line "ポケモンセンターへ"
	cont "ワープします。"
	done

_CannotUseTeleportNowText::
	text_ram wcd6d
	text "は"
	line "いま　テレポートを"
	cont "つかえない！"
	prompt

_CannotFlyHereText::
	text_ram wcd6d
	text "は"
	line "ここでは"
	cont "そらを　とべない！"
	prompt

_NotHealthyEnoughText::
	text "たいりょくが"
	line "たりない！"
	prompt

_NewBadgeRequiredText::
	text "だめだ！　あたらしい"
	line "バッジが　ひつようだ。"
	prompt

_CannotUseItemsHereText::
	text "ここでは　どうぐを"
	line "つかえない。"
	prompt

_CannotGetOffHereText::
	text "ここでは"
	line "おりられない。"
	prompt

_UsedStrengthText::
	text_ram wcd6d
	text "は"
	line "かいりきを　つかった！@"
	text_end

_CanMoveBouldersText::
	text_ram wcd6d
	text "は"
	line "いわを　うごかせる"
	cont "ように　なった！"
	done

_CurrentTooFastText::
	text "ながれが"
	line "はやすぎる！"
	prompt

_CyclingIsFunText::
	text "じてんしゃは"
	line "たのしい！"
	cont "なみのりは　あとで！"
	prompt

_GotMonText::
	text "<PLAYER>は"
	line "@"
	text_ram wcd6d
	text "を"
	cont "もらった！@"
	text_end

_SentToBoxText::
	text "てもちが　いっぱい！"
	line "@"
	text_ram wBoxMonNicks
	text "は"
	cont "パソコンの"
	cont "ボックス@"
	text_ram wStringBuffer
	text "に"
	cont "おくられた！"
	done

_BoxIsFullText::
	text "てもちが　いっぱい！"

	para "ボックスも"
	line "いっぱいで"
	cont "もう　はいらない！"

	para "ポケモンセンターで"
	line "ボックスを　かえよう！"
	done

_BoxIsFullReminderText::
	text "ボックスが"
	line "いっぱいに　なった。"
	cont "もう　ポケモンを"
	cont "あずけられない。"

	para "ポケモンセンターで"
	line "ボックスを　かえよう！"
	prompt