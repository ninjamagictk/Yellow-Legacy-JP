_FileDataDestroyedText::
	text "レポートの　ないようが"
	line "こわれています！"
	prompt

; _WouldYouLikeToSaveText::
; 	text "Would you like to"
; 	line "SAVE the game?"
; 	done

; _SavingText::
; 	text "Saving..."
; 	done

_GameSavedText::
	text "<PLAYER>は"
	line "レポートに　しっかり　かきのこした！"
	done

_OlderFileWillBeErasedText::
	text "まえの　レポートが"
	line "きえてしまいますが"
	cont "かいても　いいですか？"
	done

_WhenYouChangeBoxText::
	text "ボックスを　かえると"
	line "どうじに　レポートが"
	cont "かかれます。"

	para "それでも　いいですか？"
	done

_ChooseABoxText::
	text "ボックスを"
	line "えらんでください@"
	text_end

_EvolvedText::
	text "おめでとう！　@"
	text_ram wStringBuffer
	text "は"
	done

_IntoText::
	text_start
	line "@"
	text_ram wcd6d
	text "に　しんかした！"
	done

_StoppedEvolvingText::
	text "あれ⋯？　@"
	text_ram wStringBuffer
	text "の"
	line "へんかが　とまった！"
	prompt

_SortItemsText::
	text "どうぐを"
	next "せいとん　しますか？"
	done

_SortComplete::
	text "せいとんが"
	next "おわりました。"
	prompt

_NothingToSort::
	text "せいとんする　ものが"
	next "ありません。"
	prompt