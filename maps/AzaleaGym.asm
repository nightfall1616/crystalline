	object_const_def
	const AZALEAGYM_BUGSY
	const AZALEAGYM_BUG_CATCHER1
	const AZALEAGYM_BUG_CATCHER2
	const AZALEAGYM_BUG_CATCHER3
	const AZALEAGYM_TWIN1
	const AZALEAGYM_TWIN2
	const AZALEAGYM_GYM_GUIDE

AzaleaGym_MapScripts:
	def_scene_scripts

	def_callbacks

AzaleaGymBugsyScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BUGSY
	iftrue .FightDone
	writetext BugsyText_INeverLose
	waitbutton
	closetext
	winlosstext BugsyText_ResearchIncomplete, 0
	loadtrainer BUGSY, BUGSY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BUGSY
	opentext
	writetext Text_ReceivedHiveBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_HIVEBADGE
	readvar VAR_BADGES
	scall AzaleaGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM49_FURY_CUTTER
	iftrue .GotFuryCutter
	setevent EVENT_BEAT_TWINS_AMY_AND_MAY
	setevent EVENT_BEAT_BUG_CATCHER_BENNY
	setevent EVENT_BEAT_BUG_CATCHER_AL
	setevent EVENT_BEAT_BUG_CATCHER_JOSH
	writetext BugsyText_HiveBadgeSpeech
	promptbutton
	verbosegiveitem TM_FURY_CUTTER
	iffalse .NoRoomForFuryCutter
	setevent EVENT_GOT_TM49_FURY_CUTTER
	writetext BugsyText_FuryCutterSpeech
	waitbutton
	closetext
	end

.GotFuryCutter:
	writetext BugsyText_BugMonsAreDeep
	waitbutton
.NoRoomForFuryCutter:
	closetext
	end

AzaleaGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerTwinsAmyandmay1:
	trainer TWINS, AMYANDMAY1, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay1SeenText, TwinsAmyandmay1BeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext TwinsAmyandmay1AfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsAmyandmay2:
	trainer TWINS, AMYANDMAY2, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay2SeenText, TwinsAmyandmay2BeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext TwinsAmyandmay2AfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherBenny:
	trainer BUG_CATCHER, BUG_CATCHER_BENNY, EVENT_BEAT_BUG_CATCHER_BENNY, BugCatcherBennySeenText, BugCatcherBennyBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherBennyAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherAl:
	trainer BUG_CATCHER, AL, EVENT_BEAT_BUG_CATCHER_AL, BugCatcherAlSeenText, BugCatcherAlBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherAlAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherJosh:
	trainer BUG_CATCHER, JOSH, EVENT_BEAT_BUG_CATCHER_JOSH, BugCatcherJoshSeenText, BugCatcherJoshBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherJoshAfterBattleText
	waitbutton
	closetext
	end

AzaleaGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_BUGSY
	iftrue .AzaleaGymGuideWinScript
	opentext
	writetext AzaleaGymGuideText
	waitbutton
	closetext
	end

.AzaleaGymGuideWinScript:
	opentext
	writetext AzaleaGymGuideWinText
	waitbutton
	closetext
	end

AzaleaGymStatue:
	checkflag ENGINE_HIVEBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, BUGSY, BUGSY1
	jumpstd GymStatue2Script

BugsyText_INeverLose:
	text "Oh. It's you."
	line "Of course it is."

	para "I'm ISAAC. I"
	line "study bugs. The"
	cont "small ones that"
	cont "nobody notices."

	para "Bugs don't waste"
	line "movement. They"
	cont "don't pose."

	para "You could learn"
	line "from that."

	para "Let's see if"
	line "you have."
	done

BugsyText_ResearchIncomplete:
	text "...Huh. Clean."
	line "No wasted moves."

	para "My research isn't"
	line "done. It never"
	cont "is."

	para "Fine. You earned"
	line "this BADGE."
	done

Text_ReceivedHiveBadge:
	text "<PLAYER> received"
	line "HIVEBADGE."
	done

BugsyText_HiveBadgeSpeech:
	text "That's the HIVE-"
	line "BADGE."

	para "With it, #MON"
	line "up to L30 obey"
	cont "you. Even traded"
	cont "ones."

	para "And #MON with"
	line "CUT can use it"
	cont "outside battle."

	para "...HIVE. Don't"
	line "make the joke."

	para "Here. Take this"
	line "too."
	done

BugsyText_FuryCutterSpeech:
	text "TM49. FURY"
	line "CUTTER."

	para "Each hit in a row"
	line "gets stronger."

	para "Miss once and it"
	line "resets. No"
	cont "shortcuts."

	para "Patient. Precise."
	line "Hard. That's how"
	cont "bugs fight."
	done

BugsyText_BugMonsAreDeep:
	text "Bugs go deeper"
	line "than people"
	cont "think."

	para "Whole kingdoms"
	line "under the floor,"
	cont "if you dig."

	para "I'm still mapping"
	line "mine."
	done

BugCatcherBennySeenText:
	text "Bugs evolve fast."
	line "Fast is good."

	para "ISAAC says slow"
	line "is better. I'm"
	cont "testing that."
	done

BugCatcherBennyBeatenText:
	text "Slow wins. Ugh."
	line "He was right."
	done

BugCatcherBennyAfterBattleText:
	text "Don't tell ISAAC"
	line "he was right."

	para "He'll just nod."
	line "It's worse."
	done

BugCatcherAlSeenText:
	text "Bugs are cool and"
	line "tough! I'll prove"
	cont "it!"
	done

BugCatcherAlBeatenText:
	text "You proved you're"
	line "tougher…"
	done

BugCatcherAlAfterBattleText:
	text "ISAAC has a whole"
	line "notebook of bug"
	cont "sketches."

	para "He won't let"
	line "anyone see it."
	done

BugCatcherJoshSeenText:
	text "You saved all the"
	line "SLOWPOKE?"

	para "ISAAC said you"
	line "would. He said it"
	cont "like a fact."
	done

BugCatcherJoshBeatenText:
	text "Urrgggh!"
	done

BugCatcherJoshAfterBattleText:
	text "He's never wrong."
	line "It's annoying."
	done

TwinsAmyandmay1SeenText:
	text "AMY: You want"
	line "ISAAC? Get in"
	cont "line!"
	done

TwinsAmyandmay1BeatenText:
	text "AMY & MAY: We"
	line "lost in sync!"
	done

TwinsAmyandmay1AfterBattleText:
	text "AMY: ISAAC says"
	line "we're very in"
	cont "sync. Thanks!"
	done

TwinsAmyandmay2SeenText:
	text "MAY: We battle as"
	line "one. Like a"
	cont "hive!"
	done

TwinsAmyandmay2BeatenText:
	text "AMY & MAY: We"
	line "lost in sync!"
	done

TwinsAmyandmay2AfterBattleText:
	text "MAY: ISAAC says"
	line "hives work best"
	cont "together. Cute."
	done

AzaleaGymGuideText:
	text "Yo, challenger!"

	para "ISAAC's quiet, but"
	line "he knows bugs"
	cont "inside and out."

	para "Bug #MON hate"
	line "fire. FLYING moves"
	cont "work too."

	para "And don't strike"
	line "a pose mid-fight."
	cont "He notices."
	done

AzaleaGymGuideWinText:
	text "Well done! Two"
	line "trainers, zero"
	cont "wasted moves."

	para "...Okay, one."
	line "You posed."
	done

AzaleaGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, AZALEA_TOWN, 5
	warp_event  5, 15, AZALEA_TOWN, 5

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, AzaleaGymStatue
	bg_event  6, 13, BGEVENT_READ, AzaleaGymStatue

	def_object_events
	object_event  5,  7, SPRITE_BUGSY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaGymBugsyScript, -1
	object_event  5,  3, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherBenny, -1
	object_event  8,  8, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherAl, -1
	object_event  0,  2, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherJosh, -1
	object_event  4, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay1, -1
	object_event  5, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay2, -1
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, AzaleaGymGuideScript, -1
