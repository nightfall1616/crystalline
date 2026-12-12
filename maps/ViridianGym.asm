	object_const_def
	const VIRIDIANGYM_BLUE
	const VIRIDIANGYM_GYM_GUIDE

ViridianGym_MapScripts:
	def_scene_scripts

	def_callbacks

ViridianGymBlueScript:
	faceplayer
	opentext
	checkflag ENGINE_EARTHBADGE
	iftrue .FightDone
	writetext LeaderBlueBeforeText
	waitbutton
	closetext
	winlosstext LeaderBlueWinText, 0
	loadtrainer BLUE, BLUE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BLUE
	opentext
	writetext Text_ReceivedEarthBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_EARTHBADGE
	writetext LeaderBlueAfterText
	waitbutton
	closetext
	end

.FightDone:
	writetext LeaderBlueEpilogueText
	waitbutton
	closetext
	end

ViridianGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BLUE
	iftrue .ViridianGymGuideWinScript
	writetext ViridianGymGuideText
	waitbutton
	closetext
	end

.ViridianGymGuideWinScript:
	writetext ViridianGymGuideWinText
	waitbutton
	closetext
	end

ViridianGymStatue:
	checkflag ENGINE_EARTHBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script

.Beaten:
	gettrainername STRING_BUFFER_4, BLUE, BLUE1
	jumpstd GymStatue2Script

LeaderBlueBeforeText:
	text "Anders: Yo,"
	line "<PLAY_G>!"

	para "Three years. You"
	line "beat me for the"
	cont "title with a"
	cont "PIKACHU. Just one."

	para "One PIKACHU!"
	line "Do you know how"
	cont "that looks on a"
	cont "resume?"

	para "I was not in the"
	line "mood at CINNABAR."

	para "But I am now."

	para "…You beat every"
	line "GYM in JOHTO too?"

	para "Figures."

	para "Alright, CHAMP."
	line "Rematch. No"
	cont "PIKACHU tricks."
	done

LeaderBlueWinText:
	text "Anders: …No way."

	para "Again?!"

	para "Tch. Fine."
	line "Take it. It's the"
	cont "EARTHBADGE."
	done

Text_ReceivedEarthBadge:
	text "<PLAYER> received"
	line "EARTHBADGE."
	done

LeaderBlueAfterText:
	text "Anders: …"

	para "Okay. I get it."
	line "You're not lucky."

	para "You're just good."
	line "Annoyingly good."

	para "But I'm going to"
	line "beat you someday."

	para "Bring the PIKACHU"
	line "next time. I want"
	cont "my revenge on it."
	done

LeaderBlueEpilogueText:
	text "Anders: Listen."

	para "Don't you dare"
	line "lose to anyone"
	cont "before me. Got it?"
	done

ViridianGymGuideText:
	text "Yo, CHAMP in"
	line "making!"

	para "How's it going?"
	line "Looks like you're"
	cont "on a roll."

	para "The GYM LEADER was"
	line "CHAMPION once,"
	cont "three years ago."

	para "For about five"
	line "minutes."

	para "Then some kid"
	line "with a PIKACHU"
	cont "showed up."

	para "…Wait. That was"
	line "you, wasn't it?"
	done

ViridianGymGuideWinText:
	text "Man, you are truly"
	line "tough…"

	para "He's going to sulk"
	line "for a week."

	para "Again."
	done

ViridianGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, VIRIDIAN_CITY, 1
	warp_event  5, 17, VIRIDIAN_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, ViridianGymStatue
	bg_event  6, 13, BGEVENT_READ, ViridianGymStatue

	def_object_events
	object_event  5,  3, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianGymBlueScript, EVENT_VIRIDIAN_GYM_BLUE
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianGymGuideScript, EVENT_VIRIDIAN_GYM_BLUE
