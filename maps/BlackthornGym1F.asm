	object_const_def
	const BLACKTHORNGYM1F_CLAIR
	const BLACKTHORNGYM1F_COOLTRAINER_M1
	const BLACKTHORNGYM1F_COOLTRAINER_M2
	const BLACKTHORNGYM1F_COOLTRAINER_F
	const BLACKTHORNGYM1F_GYM_GUIDE

BlackthornGym1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BlackthornGym1FBouldersCallback

BlackthornGym1FBouldersCallback:
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_1
	iffalse .skip1
	changeblock 8, 2, $3b ; fallen boulder 2
.skip1
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_2
	iffalse .skip2
	changeblock 2, 4, $3a ; fallen boulder 1
.skip2
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_3
	iffalse .skip3
	changeblock 8, 6, $3b ; fallen boulder 2
.skip3
	endcallback

BlackthornGymClairScript:
	faceplayer
	opentext
	checkflag ENGINE_RISINGBADGE
	iftrue .AlreadyGotBadge
	checkevent EVENT_BEAT_CLAIR
	iftrue .FightDone
	writetext ClairIntroText
	waitbutton
	closetext
	winlosstext ClairWinText, 0
	loadtrainer CLAIR, CLAIR1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CLAIR
	opentext
	writetext ClairText_GoToDragonsDen
	waitbutton
	closetext
	setevent EVENT_BEAT_COOLTRAINERM_PAUL
	setevent EVENT_BEAT_COOLTRAINERM_CODY
	setevent EVENT_BEAT_COOLTRAINERM_MIKE
	setevent EVENT_BEAT_COOLTRAINERF_FRAN
	setevent EVENT_BEAT_COOLTRAINERF_LOLA
	clearevent EVENT_MAHOGANY_MART_OWNERS
	setevent EVENT_BLACKTHORN_CITY_GRAMPS_BLOCKS_DRAGONS_DEN
	clearevent EVENT_BLACKTHORN_CITY_GRAMPS_NOT_BLOCKING_DRAGONS_DEN
	end

.FightDone:
	writetext ClairText_TooMuchToExpect
	waitbutton
	closetext
	end

.AlreadyGotBadge:
	checkevent EVENT_GOT_TM24_DRAGONBREATH
	iftrue .GotTM24
	writetext BlackthornGymClairText_YouKeptMeWaiting
	promptbutton
	giveitem TM_DRAGONBREATH
	iffalse .BagFull
	getitemname STRING_BUFFER_3, TM_DRAGONBREATH
	writetext BlackthornGymText_ReceivedTM24
	playsound SFX_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_TM24_DRAGONBREATH
	writetext BlackthornGymClairText_DescribeTM24
	promptbutton
	sjump .GotTM24

.BagFull:
	writetext BlackthornGymClairText_BagFull
	waitbutton
	closetext
	end

.GotTM24:
	writetext BlackthornGymClairText_League
	waitbutton
	closetext
	end

TrainerCooltrainermPaul:
	trainer COOLTRAINERM, PAUL, EVENT_BEAT_COOLTRAINERM_PAUL, CooltrainermPaulSeenText, CooltrainermPaulBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermPaulAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermMike:
	trainer COOLTRAINERM, MIKE, EVENT_BEAT_COOLTRAINERM_MIKE, CooltrainermMikeSeenText, CooltrainermMikeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermMikeAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfLola:
	trainer COOLTRAINERF, LOLA, EVENT_BEAT_COOLTRAINERF_LOLA, CooltrainerfLolaSeenText, CooltrainerfLolaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfLolaAfterBattleText
	waitbutton
	closetext
	end

BlackthornGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_CLAIR
	iftrue .BlackthornGymGuideWinScript
	writetext BlackthornGymGuideText
	waitbutton
	closetext
	end

.BlackthornGymGuideWinScript:
	writetext BlackthornGymGuideWinText
	waitbutton
	closetext
	end

BlackthornGymStatue:
	checkflag ENGINE_RISINGBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, CLAIR, CLAIR1
	jumpstd GymStatue2Script

ClairIntroText:
	text "Faust has been"
	line "expecting you."

	para "Faust knows the"
	line "outcome of this"
	cont "battle already."

	para "Faust also knows"
	line "dragon #MON"
	cont "better than anyone"

	para "in this region."
	line "Possibly any"
	cont "region."

	para "Faust will not"
	line "hold back. That"
	cont "would be"
	cont "inefficient."
	done

ClairWinText:
	text "…"

	para "Faust's prediction"
	line "contained an"
	cont "error."

	para "Faust will review"
	line "the calculations."
	done

ClairText_GoToDragonsDen:
	text "Faust does not"
	line "concede this."

	para "You won. That is"
	line "a fact. It is not"
	cont "yet a conclusion."

	para "Behind this GYM"
	line "is DRAGON'S DEN."

	para "At its center is"
	line "a shrine. Go."

	para "Prove to the"
	line "elder that your"
	cont "ideals are not"
	cont "lazy."

	para "Then Faust will"
	line "recognize you."
	cont "Probably."
	done

ClairText_TooMuchToExpect:
	text "Is something the"
	line "matter?"

	para "Faust expected"
	line "more of you."
	cont "Faust is rarely"
	cont "wrong twice."
	done

BlackthornGymClairText_YouKeptMeWaiting:
	text "You kept Faust"
	line "waiting. Faust"
	cont "had predicted"
	cont "that too."

	para "Here. Take this."
	done

BlackthornGymText_ReceivedTM24:
	text "<PLAYER> received"
	line "TM24."
	done

BlackthornGymClairText_DescribeTM24:
	text "DRAGONBREATH."

	para "No, it is not"
	line "actual dragon's"
	cont "breath."

	para "Faust anticipated"
	line "that question."
	done

BlackthornGymClairText_BagFull:
	text "Your bag is full."
	line "Faust is not"
	cont "surprised."
	done

BlackthornGymClairText_League:
	text "The #MON LEAGUE"
	line "is east of NEW"
	cont "BARK TOWN."

	para "SURF east. The"
	line "route is hard."

	para "Do not lose."
	line "If you lose, it"
	cont "reflects poorly"
	cont "on Faust."

	para "Faust knows you"
	line "won't. Faust is"
	cont "always right."

	para "…Mostly."
	done

CooltrainermPaulSeenText:
	text "First time facing"
	line "dragons? Faust"
	cont "predicted this."
	done

CooltrainermPaulBeatenText:
	text "My dragons lost?"
	line "Faust didn't"
	cont "predict THAT."
	done

CooltrainermPaulAfterBattleText:
	text "Dr. Ratio wants to"
	line "see you again?"

	para "Faust says he"
	line "talks too much."
	done

CooltrainermMikeSeenText:
	text "My chance of"
	line "losing? Faust"
	cont "says zero."
	done

CooltrainermMikeBeatenText:
	text "Faust was wrong."
	line "Don't tell her."
	done

CooltrainermMikeAfterBattleText:
	text "Faust knows a lot."
	line "She doesn't know"
	cont "everything."

	para "Don't tell her"
	line "that either."
	done

CooltrainerfLolaSeenText:
	text "Dragons are"
	line "sacred #MON."

	para "Faust says they"
	line "know more than"
	cont "people do."

	para "Except Faust."
	done

CooltrainerfLolaBeatenText:
	text "Way to go!"
	done

CooltrainerfLolaAfterBattleText:
	text "Dragons are weak"
	line "to dragon-type"
	cont "moves."

	para "Faust told me"
	line "that. Twice."
	done

BlackthornGymGuideText:
	text "Yo! CHAMP in"
	line "making!"

	para "Last GYM! Count"
	line "on me!"

	para "Faust uses the"
	line "sacred dragon-"
	cont "type #MON."

	para "She'll tell you"
	line "she already knows"
	cont "how it ends."

	para "Ice-type moves"
	line "might change her"
	cont "mind."
	done

BlackthornGymGuideWinText:
	text "You beat Faust!"

	para "She'll say she"
	line "predicted it."
	cont "She didn't."

	para "Next: the #MON"
	line "LEAGUE!"
	done

BlackthornGym1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, BLACKTHORN_CITY, 1
	warp_event  5, 17, BLACKTHORN_CITY, 1
	warp_event  1,  7, BLACKTHORN_GYM_2F, 1
	warp_event  7,  9, BLACKTHORN_GYM_2F, 2
	warp_event  2,  6, BLACKTHORN_GYM_2F, 3
	warp_event  7,  7, BLACKTHORN_GYM_2F, 4
	warp_event  7,  6, BLACKTHORN_GYM_2F, 5

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, BlackthornGymStatue
	bg_event  6, 15, BGEVENT_READ, BlackthornGymStatue

	def_object_events
	object_event  5,  3, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BlackthornGymClairScript, -1
	object_event  6,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermMike, -1
	object_event  1, 14, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermPaul, -1
	object_event  9,  2, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerfLola, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BlackthornGymGuideScript, -1
