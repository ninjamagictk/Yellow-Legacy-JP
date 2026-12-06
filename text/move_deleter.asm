_MoveDeleterGreetingText::
	text "ポケモンに"
	line "わざを　わすれさせて"
	cont "ほしいかね？"
	done

_MoveDeleterSaidYesText::
	text "どの　ポケモンに"
	line "わすれさせるかね？"
	prompt

_MoveDeleterWhichMoveText::
	text "では　どの　わざを"
	line "わすれさせる？"
	done

_MoveDeleterConfirmText::
	text "@"
	text_ram wStringBuffer
	text "を"
	line "わすれさせるかね？"
	prompt

_MoveDeleterForgotText::
	text "@"
	text_ram wStringBuffer
	text "を"
	line "きれいに　わすれた！"
	prompt

_MoveDeleterByeText::
	text "また　おいで！"
	done

_MoveDeleterOneMoveText::
	text "その　ポケモンは"
	line "わざが　ひとつしか"
	cont "ない。　ほかに　する？"
	done