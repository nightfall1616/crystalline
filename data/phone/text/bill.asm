BillPhoneMornGreetingText:
	text "Good morning."

	para "This is SPECIALIST"
	line "POLO's STORAGE"

	para "SYSTEM HOTLINE."
	done

BillPhoneDayGreetingText:
	text "Good day."

	para "This is SPECIALIST"
	line "POLO's STORAGE"

	para "SYSTEM HOTLINE."
	done

BillPhoneNiteGreetingText:
	text "Good evening."

	para "This is SPECIALIST"
	line "POLO's STORAGE"

	para "SYSTEM HOTLINE."
	done

BillPhoneGenericText:
	text "Who's calling?"

	para "<PLAY_G>, is it?"
	line "Pulling up your"
	cont "file…"

	para "<……>"
	line "<……>"
	done

BillPhoneNotFullText:
	text "Scan complete."

	para "<PLAY_G>, your BOX"
	line "has room for @"
	text_ram wStringBuffer3
	text_start
	cont "more #MON."

	para "Plenty of storage."
	line "Go use it."
	done

BillPhoneNearlyFullText:
	text "Scan complete."

	para "<PLAY_G>, your BOX"
	line "has room for only"
	cont "@"
	text_ram wStringBuffer3
	text " more #MON."

	para "Recommendation:"
	line "switch BOXES soon."
	done

BillPhoneFullText:
	text "Scan complete."

	para "<PLAY_G>, your BOX"
	line "is at capacity."

	para "Switch BOXES, or"
	line "new catches will"
	cont "have nowhere to"
	cont "go."
	done

BillPhoneNewlyFullText:
	text "<PLAY_G>?"
	line "SPECIALIST POLO."

	para "Automated alert:"
	line "your last #MON"
	cont "filled your BOX."

	para "Switch BOXES"
	line "before you catch"
	cont "anything else."

	para "…That wasn't"
	line "automated. I just"
	cont "wanted to check."

	para "Bye."
	done
