_CardKeySuccessText1::
	text "ピンポーン！@"
	text_end

_CardKeySuccessText2::
	text_start
	line "カードキーで"
	cont "とびらが　ひらいた！"
	done

_CardKeyFailText::
	text "だめだ！"
	line "カードキーが　いる！"
	done

_TrainerNameText::
	text_ram wcd6d
	text "『@"
	text_end

_NoNibbleText::
	text "なにも　つれない！"
	prompt

_NothingHereText::
	text "ここには　なにも"
	line "いない　みたいだ。"
	prompt

_ItsABiteText::
	text "おっ！"
	line "ひいてる！"
	prompt

_ExclamationText::
	text "!"
	done

_GroundRoseText::
	text "どこかで　じめんが"
	line "もりあがった！"
	done

_BoulderText::
	text "かいりきが　ないと"
	line "うごかせない！"
	done

_MartSignText::
	text "ほしい　どうぐが"
	line "なんでも　そろう！"
	cont "フレンドリィショップ"
	done

_PokeCenterSignText::
	text "ポケモンを　げんきに！"
	line "ポケモンセンター"
	done

_FoundItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer
	text "を"
	cont "みつけた！@"
	text_end

_NoMoreRoomForItemText::
	text "これいじょう　どうぐを"
	line "もてない！"
	done

_OaksAideHiText::
	text "やあ！　おぼえてる？"
	line "オーキドはかせの"
	cont "じょしゅだよ！"

	para "ポケモンを　@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるい"
	line "つかまえていたら"
	cont "@"
	text_ram wOaksAideRewardItemName
	text "を"
	cont "わたす　ことに"
	cont "なってるんだ！"

	para "<PLAYER>！"
	line "ポケモンを　@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるい"
	cont "いじょう"
	cont "つかまえたかい？"
	done

_OaksAideUhOhText::
	text "どれどれ⋯"
	line "あれ！　まだ　@"
	text_decimal hOaksAideNumMonsOwned, 1, 3
	text "しゅるい"
	cont "しか　つかまえてないね！"

	para "@"
	text_ram wOaksAideRewardItemName
	text "が"
	line "ほしければ　@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるい"
	cont "ひつようだよ。"
	done

_OaksAideComeBackText::
	text "そうか。"

	para "@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるい　あつめたら"
	line "@"
	text_ram wOaksAideRewardItemName
	text "を"
	cont "とりに　おいで。"
	done

_OaksAideHereYouGoText::
	text "すごい！"
	line "ポケモンを　@"
	text_decimal hOaksAideNumMonsOwned, 1, 3
	text "しゅるい"
	cont "つかまえたね！"
	cont "おめでとう！"

	para "さあ　どうぞ！"
	prompt

_OaksAideGotItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wOaksAideRewardItemName
	text "を"
	cont "もらった！@"
	text_end

_OaksAideNoRoomText::
	text "おや！"
	line "@"
	text_ram wOaksAideRewardItemName
	text "を"
	cont "もつ　ばしょが"
	cont "ないようだね。"
	done

_NurseChanseyText::
	text "ラッキー『ラッキー！』"
	done
