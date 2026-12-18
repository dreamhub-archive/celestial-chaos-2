mob/verb/Skill_Book()
	if(usr.z!=2&&usr.z!=8)
		usr.movable=1
		usr.lastx=usr.x
		usr.lasty=usr.y
		usr.lastz=usr.z
		if(usr.class=="Light Mage")
			usr.loc=locate(7,7,8)
		if(usr.class=="Dark Mage")
			usr.loc=locate(7,20,8)
		if(usr.class=="Necromancer")
			usr.loc=locate(7,33,8)
		if(usr.class=="Archer")
			usr.loc=locate(7,46,8)
		if(usr.class=="Thief")
			usr.loc=locate(7,59,8)
		if(usr.class=="Tamer")
			usr.loc=locate(7,72,8)
		if(usr.class=="Warrior")
			usr.loc=locate(7,85,8)
		if(usr.class=="Hero")
			usr.loc=locate(20,85,8)
		if(usr.class=="Monk")
			usr.loc=locate(20,72,8)
		if(usr.class=="Paladin")
			usr.loc=locate(20,59,8)
		if(usr.class=="Ninja")
			usr.loc=locate(20,46,8)
		if(usr.class=="Samurai")
			usr.loc=locate(20,33,8)
		if(usr.class=="Summoner")
			usr.loc=locate(20,20,8)
	else
		usr<<"You cant use this here"
		usr<<sound('no.wav')

//skills
obj/learnable/skills
	var/upgradable=0
	layer=201
	var/learncost=10
	var/newskill
	var/skilltype="Tech"
	verb
		Skill_Info()
			set src in oview()
			usr<<"<b>[src.name]:</b> [src.info]"
			usr<<"<b>Usage:</b> [src.suffix]"
			usr<<"<b>Learn Cost:</b> [learncost] SP"
			if(src.upgradable==1)
				usr<<"Upgradable: No"
			else
				usr<<"Upgradable: Yes"

	Recall
		icon='skills.dmi'
		icon_state="recall"
		info="Return to the last visted inn from anywhere in the world"
		suffix="0 MP"
		upgradable=1
		skilltype="Spell"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Recall/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Recall
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Sound_Bubble
		icon='skills.dmi'
		icon_state="soundbubble"
		info="Send a private message to anyone in the world"
		suffix="0 MP"
		upgradable=1
		skilltype="Spell"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Sound_Bubble/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Sound_Bubble
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Scan
		icon='skills.dmi'
		icon_state="scan"
		battleuseable="Yes"
		info="Check an enemies' stats"
		manacost=5
		suffix="5 MP"
		upgradable=1
		skilltype="Spell"
		learncost=30
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Scan/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Scan
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Meditate
		icon='skills.dmi'
		icon_state="meditate"
		battleuseable="Yes"
		info="Focus your energy, restoring a small amount of HP and MP"
		manacost=0
		suffix="0 MP"
		skilltype="Tech"
		learncost=40
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Meditate/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Meditate
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Teleport
		icon='skills.dmi'
		icon_state="teleport"
		info="Teleport to a player in the world"
		manacost=15
		suffix="15 MP"
		upgradable=1
		skilltype="Spell"
		learncost=50
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Teleport/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Teleport
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Regen
		icon='skills.dmi'
		icon_state="regen"
		battleuseable="Yes"
		info="Slowly regain HP throughout battle"
		manacost=25
		suffix="25 MP"
		learncost=30
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Regen/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Regen
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Res
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores minor HP"
		manacost=5
		suffix="5 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Res/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Res
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	MeRes
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores some HP"
		manacost=25
		suffix="25 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/MeRes/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/MeRes
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	GiRes
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores more HP"
		manacost=50
		suffix="50 MP"
		learncost=30
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/GiRes/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/GiRes
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Full_Res
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores all HP"
		manacost=100
		suffix="100 MP"
		learncost=50
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Full_Res/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Full_Res
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Rev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores minor HP"
		manacost=25
		suffix="25 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Rev/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Rev
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	MeRev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores some HP"
		manacost=50
		suffix="50 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/MeRev/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/MeRev
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	GiRev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores more HP"
		manacost=75
		suffix="75 MP"
		learncost=30
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/GiRev/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/GiRev
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Full_Rev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores all HP"
		manacost=75
		suffix="75 MP"
		learncost=50
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Full_Rev/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Full_Rev
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Guardian_Angel
		icon='skills.dmi'
		icon_state="gangel"
		battleuseable="Yes"
		info="Grants the target a Guardian Angel that revives them when they die"
		learncost=50
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Guardian_Angel/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Guardian_Angel
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Sacrifice
		icon='skills.dmi'
		icon_state="sacrifice"
		battleuseable="Yes"
		info="Give your life to fully restore your allies"
		manacost=0
		suffix="0 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Sacrifice/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Sacrifice
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Chakra
		icon='skills.dmi'
		icon_state="chakra"
		battleuseable="Yes"
		info="Restores Party's HP"
		manacost=0
		suffix="0 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Chakra/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Chakra
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Backstab
		icon='skills.dmi'
		icon_state="backstab"
		battleuseable="Yes"
		info="Attack an enemy, while hidden, to cause double damage"
		manacost=15
		suffix="15 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Backstab/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Backstab
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Stealth_Attack
		icon='skills.dmi'
		icon_state="backstab"
		battleuseable="Yes"
		info="Attack an enemy, while hidden, to cause double damage"
		manacost=15
		suffix="15 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Backstab/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Backstab
					X:name="Stealth Attack"
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Fire
		icon='skills.dmi'
		icon_state="fire"
		battleuseable="Yes"
		info="Engulf an enemy in flame"
		manacost=5
		suffix="5 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Fire/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Fire
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Ice_Shard
		icon='skills.dmi'
		icon_state="iceshard"
		battleuseable="Yes"
		info="Rain shards of ice down upon an enemy"
		manacost=15
		suffix="15 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Ice_Shard/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Ice_Shard
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Ray
		icon='skills.dmi'
		icon_state="ray"
		battleuseable="Yes"
		info="Engulf an enemy in a Ray of Light"
		manacost=15
		suffix="15 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Ray/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Ray
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Holy
		icon='skills.dmi'
		icon_state="holy"
		battleuseable="Yes"
		info="Engulf an enemy in a Beam of Light"
		manacost=30
		suffix="30 MP"
		learncost=50
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Holy/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Holy
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Slash
		icon='skills.dmi'
		icon_state="slash"
		battleuseable="Yes"
		info="Tear through an enemy causing double damage"
		manacost=5
		suffix="5 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Slash/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Slash
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Twin_Slash
		icon='skills.dmi'
		icon_state="slash"
		battleuseable="Yes"
		info="Slash at an enemy twice"
		manacost=15
		suffix="15 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Twin_Slash/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Twin_Slash
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Peirce
		icon='skills.dmi'
		icon_state="peirce"
		battleuseable="Yes"
		info="Cuts through an enemies defenses"
		manacost=10
		suffix="10 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Peirce/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Peirce
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Mana_Shot
		icon='skills.dmi'
		icon_state="manashot"
		battleuseable="Yes"
		info="Fire an arrow charged with Mana at an enemy"
		manacost=0
		suffix="0 MP"
		upgradable=1
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Mana_Shot/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Mana_Shot
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Arrow_Flurry
		icon='skills.dmi'
		icon_state="arrowflurry"
		battleuseable="Yes"
		info="Attacks all enemies with a flurry of arrows"
		manacost=10
		suffix="10 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Arrow_Flurry/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Arrow_Flurry
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Mana_Blow
		icon='skills.dmi'
		icon_state="manablow"
		battleuseable="Yes"
		info="Charge your attack with Mana"
		manacost=0
		suffix="0 MP"
		upgradable=1
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Mana_Blow/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Mana_Blow
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Paralyze
		icon='skills.dmi'
		icon_state="paralyze"
		battleuseable="Yes"
		info="Stops an enemy for 3 turns"
		manacost=15
		suffix="15 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Paralyze/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Paralyze
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Stop
		icon='skills.dmi'
		icon_state="stop"
		battleuseable="Yes"
		info="Stops an enemy for 3 turns"
		manacost=15
		suffix="15 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Stop/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Stop
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Poison
		icon='skills.dmi'
		icon_state="poison"
		battleuseable="Yes"
		info="Poison an enemy, continualy draining their HP"
		manacost=25
		suffix="25 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Poison/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Poison
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Poison_Powder
		icon='skills.dmi'
		icon_state="poison"
		battleuseable="Yes"
		info="Poison an enemy, continualy draining their HP"
		manacost=25
		suffix="25 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Poison/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Poison
					X:name="Poison Powder"
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Harm
		icon='skills.dmi'
		icon_state="poison"
		battleuseable="Yes"
		info="Wound an enemy, continualy draining their HP"
		manacost=25
		suffix="25 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Poison/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Poison
					X:name="Harm"
					X:info=src.info
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Hide
		icon='skills.dmi'
		icon_state="hide"
		battleuseable="Yes"
		info="Hide, causing enemy attacks to miss"
		manacost=10
		suffix="10 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Hide/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Hide
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Leech
		icon='skills.dmi'
		icon_state="leech"
		battleuseable="Yes"
		info="Steal HP from an enemy to heal yourself"
		manacost=20
		suffix="20 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Leech/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Leech
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Tame
		icon='skills.dmi'
		icon_state="tame"
		battleuseable="Yes"
		info="Tame an enemy to join your party"
		manacost=10
		suffix="10 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Tame/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Tame
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Steal
		icon='skills.dmi'
		icon_state="steal"
		battleuseable="Yes"
		info="Steal items and gold from enemies"
		manacost=0
		suffix="0 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Steal/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Steal
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Taunt
		icon='skills.dmi'
		icon_state="taunt"
		battleuseable="Yes"
		info="Taunt an enemy so they only attack you"
		manacost=5
		suffix="5 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Taunt/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Taunt
					X:loc=usr
					usr.techs+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Animate_Dead
		icon='skills.dmi'
		icon_state="animatedead"
		battleuseable="Yes"
		info="Creates an undead party member to join your party"
		manacost=15
		suffix="15 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Animate_Dead/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Animate_Dead
					X:loc=usr
					usr.spells+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

	Fairy
		icon='skills.dmi'
		icon_state="fairy"
		battleuseable="Yes"
		info="Summons a Fairy to join your party"
		manacost=15
		suffix="15 MP"
		upgradable=1
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Animate_Dead/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Animate_Dead
					X:name="Fairy"
					X:icon_state="fairy"
					X:info="Summons a Fairy to join your party"
					X:loc=usr
					usr.fcalls+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return


	Magus
		icon='skills.dmi'
		icon_state="summon"
		battleuseable="Yes"
		info="Summon Magus, fire damage to all enemies"
		manacost=10
		suffix="10 MP"
		learncost=10
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Magus/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Magus
					X:loc=usr
					usr.fcalls+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return
	Snowman
		icon='skills.dmi'
		icon_state="summon"
		battleuseable="Yes"
		info="Summon Snowman, ice damage to all enemies"
		manacost=25
		suffix="25 MP"
		learncost=20
		verb/Learn_Skill()
			set src in oview()
			if(usr.cp>=src.learncost)
				var/required=0
				var/location=locate(src.x,src.y+2,src.z)
				var/neededskill
				for(var/obj/O in location)
					neededskill=O.name
					for(var/obj/skills/TR in usr.contents)
						if(TR.name==O.name)
							required+=1
				if(required<=0&&neededskill!=null)
					usr<<"You need to learn [neededskill] first!"
					usr<<sound('no.wav')
					return
				var/skillcount=0
				for(var/obj/skills/Snowman/R in usr.contents)
					skillcount+=1
				if(skillcount<=0)
					var/X=new/obj/skills/Snowman
					X:loc=usr
					usr.fcalls+=X
					usr.cp-=src.learncost
					usr<<sound('turn.wav')
					alert("[X] Learned","New Skill")
					return
				else
					usr<<"You already know this skill"
					usr<<sound('no.wav')
					return
				return
			else
				usr<<"You dont have enough SP"
				usr<<sound('no.wav')
				return

//learnt skills
obj/exit
	icon='extra.dmi'
	icon_state="exit"
	layer=201
	Click()
		usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
		if(usr.partyleader==usr)
			usr.movable=0