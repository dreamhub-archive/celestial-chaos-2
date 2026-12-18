//skills
obj/skills
	var/damplus=0
	var/upgradable=0
	var/learncost=10
	var/skilltype="Tech"
	layer=1
	verb
		Description()
			usr<<"<b>[src.name]:</b> [src.info]"
			usr<<"Current Tech Level: Effect Plus [src.damplus]"
	verb
		Upgrade()
			switch(alert("How will you Upgrade","Upgrade","Effect","Lower Cost","Help"))
				if("Effect")
					if(src.upgradable==1)
						usr<<"This Tech's Effect cannot be Improved any Further"
						return
					var/impby=input("Spend how many of your [usr.cp] Skill Points?","Upgrade Skill")as num
					var/check=(usr.level*10)-src.damplus-impby
					if(check<0)
						usr<<"Max Tech Level is 10 times your Level"
						return
					check=0
					check=src.damplus+impby
					if(check<0)
						usr<<"You cannot set the Tech Level below 0!"
						return
					if(impby<=usr.cp)
						usr.cp-=impby
						src.damplus+=impby
						if(src.manacost!=0&&impby>0)
							src.manacost+=impby
						src.suffix="[src.manacost] MP"
						if(usr.class=="Samurai"||usr.class=="Monk")
							src.suffix="[src.manacost] HP"
					else
						usr<<"You dont have that many SP"
				if("Lower Cost")
					if(src.manacost<=5)
						usr<<"The cost of this Tech cannot get any lower"
						return
					else
						var/impby=input("Spend how many of your [usr.cp] Skill Points?","Upgrade Skill")as num
						var/check=src.manacost-impby
						if(impby<0)
							usr<<"Cant use Negatives!"
							return
						if(check<5)
							usr<<"You cant lower it that much, Minimum of 5"
							return
						if(impby<=usr.cp)
							usr.cp-=impby
							src.manacost-=impby
							src.suffix="[src.manacost] MP"
							if(usr.class=="Samurai"||usr.class=="Monk")
								src.suffix="[src.manacost] HP"
						else
							usr<<"You dont have that many SP"
				if("Help")
					usr<<""
					usr<<"<b>Upgrading:</b> Upgrading your Techs will cost you SP, or Skill Points.  You gain SP each time you level."
					usr<<""
					usr<<"<b>Effect:</b> This will increase the effect of your Tech, Effect + 1, Cost + 1."
					usr<<"Raising the Effect of your Techs will cause them to deal more damage, or to heal more, depending on the Tech Type, but, It will also cost you more MP/HP to use upgraded skills."
					usr<<"<b>Note:</b> Inputing a negative number will reverse the Effect Raising, Giving you back SP by lowering Effect of a skill. (Note: this will not lower the skill's cost)"
					usr<<""
					usr<<"<b>Lower Cost:</b> This can be used to lower the cost of a Tech, 5 MP/HP minimum."
					usr<<"Since raising the Effect Level of a Tech will cause it to cost you more MP/HP you may want to spend some of your SP lowering the cost. This way you can cause more damage without spending more MP/HP"

//all
	Recall
		icon='skills.dmi'
		icon_state="recall"
		info="Return to the last visited inn from anywhere in the world"
		suffix="0 MP"
		upgradable=1
		skilltype="Spell"
		learncost=10
		verb/Cast()
			if(usr.z==2||usr.z==8||usr.z==6)
				usr<<"You cant cast this here!"
				return
			if(usr.firstmovieseen==0&&usr.level==1)
				for(var/obj/hud/battle/S in usr.client.screen)
					del S
				if(usr.party!=1)
					usr.startgamemovie()
					usr.firstmovieseen=1
				else
					alert(usr,"Please Leave your party and/or Dismiss your Partner before performing this action","Cut Scene Error")
				return
			if(usr.z!=2)
				var/recallto
				switch(alert("Where would you like to Recall to?","Recall","Arial","Last Inn"))
					if("Arial")
						recallto="Arial"
					if("Last Inn")
						recallto="Last Inn"
				for(var/obj/hud/battle/S in usr.client.screen)
					del S
				usr.icon_state="cast"
				usr.song='world1.mid'
				if(usr.music==1)
					usr<<sound('world1.mid',1)
				else
					usr<<sound(null)
				usr.safe=1
				if(recallto=="Last Inn")
					usr.loc=locate(usr.respx,usr.respy,usr.respz)
				else
					usr.loc=locate(33,66,1)
				if(usr.player2!=null)
					usr.player2:safe=1
					usr.player2:loc=usr.loc
					if(usr.player3!=null)
						usr.player3:safe=1
						usr.player3:loc=usr.loc
						if(usr.player4!=null)
							usr.player4:safe=1
							usr.player4:loc=usr.loc
				if(usr.z==2)
					usr.icon_state="battle"
				else
					usr.icon_state=""
	Sound_Bubble
		icon='skills.dmi'
		icon_state="soundbubble"
		info="Send a private message to anyone in the world"
		suffix="0 MP"
		upgradable=1
		skilltype="Spell"
		learncost=20
		verb/Cast()
			if(usr!=null)
				var/listy=new/list()
				for(var/mob/player/M in world)
					if(M.key)
						listy+=M
				var/mob/M=input("Send to Whom?","Sound Bubble")as mob in listy
				var/t=input("What to Whisper?","Sound Bubble")as text
				M<<"<font color=white><b>PM</b> [usr] whispers: [t]"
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
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.turn=0
					usr.icon_state="cast"
					var/moblist=new/list()
					for(var/mob/M in view(10,usr))
						moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.mp-=src.manacost
					usr<<browse({"
						<html><title>Enemy's Profile</title><body bgcolor="#191970" text="#D3D3D3">
						<B><center>
						[target:name] {[target:guild]}
						<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
						<TR>
						<td align="center"><b>HP: [target:hp]/[target:mhp]</TD>
						<td align="center"><b>MP: [target:mp]/[target:mmp]</TD>
						<td align="center"><b>SP: [target:cp]</TD>
						</TR>
						</table><br>
						<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
						<TR>
						<td align="center"><b>Gold: [target:gold]</TD>
						<td align="center"><b>Level: [target:level]</TD>
						<td align="center"><b>Exp: [target:exp]/[target:nexp]</TD>
						</TR>
						</table><br>
						<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
						<tr>
						<td align="center"><b>Strength: [target:str]/[target:mstr]</TD>
						<td align="center"><b>Defense:[target:def]/[target:mdef]</TD>
						</tr>
						<tr>
						<td align="center"><b>Magic: [target:mgc]/[target:mmgc]</TD>
						<td align="center"><b>Magic Defense: [target:mgcdef]/[target:mmgcdef]</TD>
						</tr>
						<tr>
						<td align="center"><b>Dexterity: [target:dex]/[target:mdex]</TD>
						<td align="center"><b>Agility: [target:agi]/[target:magi]</TD>
						</tr>
						</table><br>
						<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
						<tr>
						<td align="center"><b>HP Gain:<br>[target:minhpup]-[target:maxhpup]</TD>
						<td align="center"><b>MP Gain:<br>[target:minmpup]-[target:maxmpup]</TD>
						</tr>
						<tr>
						<td align="center"><b>Strength Gain:<br>[target:minstrup]-[target:maxstrup]</TD>
						<td align="center"><b>Defense Gain:<br>[target:mindefup]-[target:maxdefup]</TD>
						</tr>
						<tr>
						<td align="center"><b>Magic Gain:<br>[target:minmgcup]-[target:maxmgcup]</TD>
						<td align="center"><b>Magic Defense Gain:<br>[target:minmgcdefup]-[target:maxmgcdefup]</TD>
						</tr>
						<tr>
						<td align="center"><b>Dexterity Gain:<br>[target:mindexup]-[target:maxdexup]</TD>
						<td align="center"><b>Agility Gain:<br>[target:minagiup]-[target:maxagiup]</TD>
						</tr>
						</table><br>
						<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
						<tr>
						<td align="center"><b>Description:</TD>
						</tr>
						<tr>
						<td align="center"><b>[target:chartype]</TD>
						</tr>
						</table>
						"},"window=Player Profile;file=Player Profile;display=1;clear=0;size=300x300;border=0;can_close=1;can_resize=1;can_minimize=1;titlebar=1")
					sleep(10)
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1||usr.z==2)
						usr.cancast=0
						if(usr.pvp==1)
							usr.pvpturncounter()
						else
							usr.turncounter()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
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
		verb/Use()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						usr.icon_state="cast"
						view()<<"[usr] enters a meditative state"
						view()<<sound('meditate.wav')
						usr.hp+=round(usr.mhp/rand(10,20))+src.damplus
						usr.mp+=round(usr.mmp/rand(10,20))+src.damplus
						if(usr.hp>usr.mhp)
							usr.hp=usr.mhp
						if(usr.mp>usr.mmp)
							usr.mp=usr.mmp
						var/obj/SO=new/obj/spellover
						SO.loc=usr:loc
						flick("res",SO)
						sleep(20)
						del SO
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							usr:deathcheck()
						return
					else
						usr<<"This skill can only be used in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
	Teleport
		icon='skills.dmi'
		icon_state="teleport"
		info="Teleport to a player in the world"
		manacost=15
		suffix="15 MP"
		upgradable=1
		skilltype="Spell"
		learncost=50
		verb/Cast()
			if(usr!=null)
				if(usr.z==2||usr.z==8||usr.z==6||usr.movable==1)
					usr<<"You cant teleport right now!"
					return
				var/listy=new/list()
				for(var/mob/player/M in world)
					if(M.key)
						listy+=M
				var/mob/M=input("Teleport to whom?","Teleport")as mob in listy
				if(M.z==2||M.z==6||M.z==8)
					usr<<"You cant teleport to them there!"
				else
					oview()<<"[usr] teleports to [M]"
					usr.monsterleveltype=M.monsterleveltype
					usr.minmonsterlevel=M.minmonsterlevel
					usr.maxmonsterlevel=M.maxmonsterlevel
					usr.safe=M.safe
					usr.mp-=src.manacost
					usr.loc=M.loc
					view()<<"[usr] appears before [M]"



//healing
	Regen
		icon='skills.dmi'
		icon_state="regen"
		battleuseable="Yes"
		info="Slowly regain HP throughout battle"
		manacost=25
		suffix="25 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view())
							if(M.chartype!="Monster")
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						if(target:chartype=="Boss")
							usr<<"Immune!"
							goto endcast
						view()<<"[usr] casts [src] on [target]"
						target:poisoned=(-1)
						usr.mp-=src.manacost
						view()<<sound('battlestart.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("res",SO)
						sleep(20)
						del SO
						endcast
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Res
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores minor HP"
		manacost=5
		suffix="5 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round(usr.mgc+rand(-2,2))+src.damplus
					if(target:hp<=0)
						usr.healshow=0
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	MeRes
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores some HP"
		manacost=25
		suffix="25 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round(usr.mgc*2+rand(-2,2))+src.damplus
					if(target:hp<=0)
						usr.healshow=0
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	GiRes
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores more HP"
		manacost=50
		suffix="50 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round(usr.mgc*3+rand(-2,2))+src.damplus
					if(target:hp<=0)
						usr.healshow=0
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Full_Res
		icon='skills.dmi'
		icon_state="res"
		battleuseable="Yes"
		info="Restores all HP"
		manacost=100
		suffix="100 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round(target:mhp)
					if(target:hp<=0)
						usr.healshow=0
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Rev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores minor HP"
		manacost=25
		suffix="25 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round(usr.mgc+rand(-2,2))+src.damplus
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	MeRev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores some HP"
		manacost=50
		suffix="50 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round((usr.mgc*2)+rand(-2,2))+src.damplus
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	GiRev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores more HP"
		manacost=75
		suffix="75 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=round((usr.mgc*3)+rand(-2,2))+src.damplus
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Full_Rev
		icon='skills.dmi'
		icon_state="rev"
		battleuseable="Yes"
		info="Revives and Restores all HP"
		manacost=150
		suffix="150 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.healshow=target:mhp
					target:hp+=usr.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Guardian_Angel
		icon='skills.dmi'
		icon_state="gangel"
		battleuseable="Yes"
		info="Grants the target a Guardian Angel that revives them when they die"
		manacost=100
		suffix="100 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					target:guardianangel=1
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Sacrifice
		icon='skills.dmi'
		icon_state="sacrifice"
		battleuseable="Yes"
		info="Give your life to fully restore your allies"
		manacost=0
		suffix="0 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						view()<<"[usr] sacrifices themself"
						if(usr.partyleader!=null)
							usr.healshow=usr.partyleader:mhp-usr.partyleader:hp
							usr.partyleader:hp+=usr.healshow
							usr.partyleader:healshow()
							view()<<sound('meditate.wav')
							var/obj/SO=new/obj/spellover
							SO.loc=usr.partyleader:loc
							flick("res",SO)
							sleep(20)
							del SO
						if(usr.partyleader:player2!=null)
							usr.healshow=usr.partyleader:player2:mhp-usr.partyleader:player2:hp
							usr.partyleader:player2:hp+=usr.healshow
							usr.partyleader:player2:healshow()
							var/obj/SO=new/obj/spellover
							SO.loc=usr.partyleader:player2:loc
							flick("res",SO)
							sleep(20)
							del SO
						if(usr.partyleader:player3!=null)
							usr.healshow=usr.partyleader:player3:mhp-usr.partyleader:player3:hp
							usr.partyleader:player3:hp+=usr.healshow
							usr.partyleader:player3:healshow()
							var/obj/SO=new/obj/spellover
							SO.loc=usr.partyleader:player3:loc
							flick("res",SO)
							sleep(20)
							del SO
						if(usr.partyleader:player4!=null)
							usr.healshow=usr.partyleader:player4:mhp-usr.partyleader:player4:hp
							usr.partyleader:player4:hp+=usr.healshow
							usr.partyleader:player4:healshow()
							var/obj/SO=new/obj/spellover
							SO.loc=usr.partyleader:player4:loc
							flick("res",SO)
							sleep(20)
							del SO
						usr.damageshow=usr.mhp
						usr.damageshow()
						usr.hp=0
						sleep(5)
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							usr.deathcheck()
					else
						usr<<"This Technique can only be used in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use techniques during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Chakra
		icon='skills.dmi'
		icon_state="chakra"
		battleuseable="Yes"
		info="Restores Party's HP"
		manacost=0
		suffix="0 MP"
		verb/Use()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						usr.icon_state="cast"
						view()<<"[usr] starts to glow"
						if(usr.partyleader!=null)
							usr.healshow=round(usr.partyleader:mhp/rand(10,20))+src.damplus
							usr.partyleader:chakra()
						if(usr.partyleader:player2!=null)
							usr.healshow=round(usr.partyleader:player2:mhp/rand(10,20))+src.damplus
							usr.partyleader:player2:chakra()
						if(usr.partyleader:player3!=null)
							usr.healshow=round(usr.partyleader:player3:mhp/rand(10,20))+src.damplus
							usr.partyleader:player3:chakra()
						if(usr.partyleader:player4!=null)
							usr.healshow=round(usr.partyleader:player4:mhp/rand(10,20))+src.damplus
							usr.partyleader:player4:chakra()
						sleep(5)
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							usr.deathcheck()
					else
						usr<<"This Technique can only be used in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use techniques during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

//damage
	Backstab
		icon='skills.dmi'
		icon_state="backstab"
		battleuseable="Yes"
		info="Attack an enemy, while hidden, to cause double damage"
		manacost=15
		suffix="15 MP"
		verb/Use()
			if(usr.hiding<=0)
				usr<<"You need to use Hide first!"
				usr<<sound('no.wav')
				return
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for skill","Skill Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[usr] sneaks up and stabs their weapon through [target]"
						usr.damageshow=(2*usr.str)-target:def+rand(-1,2)+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						usr.mp-=src.manacost
						view()<<sound('attack.wav')
						sleep(5)
						flick("attack",usr)
						sleep(5)
						flick("damage",target)
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This skill can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Fire
		icon='skills.dmi'
		icon_state="fire"
		battleuseable="Yes"
		info="Engulf an enemy in flame"
		manacost=5
		suffix="5 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[usr] casts [src] on [target]"
						usr.damageshow=usr.mgc-target:mgcdef+rand(-1,2)+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('fire.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("fire",SO)
						sleep(20)
						del SO
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Ice_Shard
		icon='skills.dmi'
		icon_state="iceshard"
		battleuseable="Yes"
		info="Rain shards of ice down upon an enemy"
		manacost=15
		suffix="15 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[usr] casts [src] on [target]"
						usr.damageshow=(usr.mgc*2)-target:mgcdef+rand(-1,2)+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('glass.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("iceshard",SO)
						sleep(20)
						del SO
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Ray
		icon='skills.dmi'
		icon_state="ray"
		battleuseable="Yes"
		info="Engulf an enemy in a Ray of Light"
		manacost=15
		suffix="15 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[usr] casts [src] on [target]"
						usr.damageshow=usr.mgc-target:mgcdef+rand(-1,2)+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('battlestart.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("ray",SO)
						sleep(20)
						del SO
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Holy
		icon='skills.dmi'
		icon_state="holy"
		battleuseable="Yes"
		info="Engulf an enemy in a Beam of Light"
		manacost=30
		suffix="30 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[usr] casts [src] on [target]"
						usr.damageshow=(usr.mgc*2)-target:mgcdef+rand(-1,2)+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('battlestart.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("ray",SO)
						sleep(20)
						del SO
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

	Slash
		icon='skills.dmi'
		icon_state="slash"
		battleuseable="Yes"
		info="Tear through an enemy causing double damage"
		manacost=5
		suffix="5 MP"
		verb/Use()
			heresthespot
			var/checked=0
			if(usr.weapontype=="Slash")
				if(usr.class=="Samurai")
					if(usr.hp<src.manacost)
						usr<<"Not enough HP!"
						return
					else
						checked=1
				if(usr.mp>=src.manacost||checked==1)
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.z==2)
							usr.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[usr] slashes wildly at [target]"
							if(usr.class=="Samurai")
								usr.hp-=src.manacost
							else
								usr.mp-=src.manacost
							sleep(5)
							flick("attack",usr)
							sleep(5)
							usr.playsound='attack.wav'
							usr.playsound()
							usr.damageshow=(usr.str*2)-target:def+rand(-1,2)+src.damplus
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							target:damageshow()
							target:hp-=usr.damageshow
							flick("damage",target)
							sleep(5)
							if(usr.cancast==1)
								usr.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(usr.turn==1)
							usr.cancast=1
							for(var/obj/hud/battle/topmen/H in usr.client.screen)
								del H
							usr.gone=1
							usr<<sound('choose.wav')
							usr.overlays-=/obj/selectarrow
							usr.commandremove()
							usr.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					return
			else
				usr<<"You dont have the right type of weapon equiped to use this skill!"
	Twin_Slash
		icon='skills.dmi'
		icon_state="slash"
		battleuseable="Yes"
		info="Slash at an enemy twice"
		manacost=15
		suffix="15 MP"
		verb/Use()
			heresthespot
			var/checked=0
			if(usr.weapontype=="Slash")
				if(usr.class=="Samurai")
					if(usr.hp<src.manacost)
						usr<<"Not enough HP!"
						return
					else
						checked=1
				if(usr.mp>=src.manacost||checked==1)
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.z==2)
							usr.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							var/done=0
							done
							done+=1
							view()<<"[usr] slashes wildly at [target]"
							sleep(5)
							flick("attack",usr)
							sleep(5)
							usr.playsound='attack.wav'
							usr.playsound()
							usr.damageshow=(usr.str*2)-target:def+rand(-1,2)+src.damplus
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							target:damageshow()
							target:hp-=usr.damageshow
							flick("damage",target)
							sleep(5)
							if(done<2)
								goto done
							if(usr.class=="Samurai")
								usr.hp-=src.manacost
							else
								usr.mp-=src.manacost
							if(usr.cancast==1)
								usr.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(usr.turn==1)
							usr.cancast=1
							for(var/obj/hud/battle/topmen/H in usr.client.screen)
								del H
							usr.gone=1
							usr<<sound('choose.wav')
							usr.overlays-=/obj/selectarrow
							usr.commandremove()
							usr.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					return
			else
				usr<<"You dont have the right type of weapon equiped to use this skill!"
	Peirce
		icon='skills.dmi'
		icon_state="peirce"
		battleuseable="Yes"
		info="Cuts through an enemies defenses"
		manacost=10
		suffix="10 MP"
		verb/Use()
			heresthespot
			if(usr.weapontype=="Shoot")
				if(usr.mp>=src.manacost)
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.z==2)
							usr.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[usr] fires through [target]'s Defense"
							usr.mp-=src.manacost
							sleep(5)
							flick("attack",usr)
							sleep(5)
							usr.playsound='bow.wav'
							usr.playsound()
							usr.damageshow=(usr.str)+rand(-1,2)+src.damplus
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							target:damageshow()
							target:hp-=usr.damageshow
							flick("damage",target)
							sleep(5)
							if(usr.cancast==1)
								usr.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(usr.turn==1)
							usr.cancast=1
							for(var/obj/hud/battle/topmen/H in usr.client.screen)
								del H
							usr.gone=1
							usr<<sound('choose.wav')
							usr.overlays-=/obj/selectarrow
							usr.commandremove()
							usr.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					return
			else
				usr<<"You dont have the right type of weapon equiped to use this skill!"
	Mana_Shot
		icon='skills.dmi'
		icon_state="manashot"
		battleuseable="Yes"
		info="Fire an arrow charged with Mana at an enemy"
		manacost=0
		suffix="0 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.weapontype=="Shoot")
				if(usr.mp>=src.manacost)
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.z==2)
							usr.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/attacke=input("How much MP will you use? [usr.mp] Max","Mana Shot")as num
							if(attacke>usr.mp||attacke<0)
								goto gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[usr] charges an arrow with [attacke] Mana"
							usr.mp-=attacke
							sleep(5)
							flick("attack",usr)
							sleep(5)
							usr.playsound='bow.wav'
							usr.playsound()
							usr.damageshow=(attacke*3)-target:def+src.damplus
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							target:damageshow()
							target:hp-=usr.damageshow
							flick("damage",target)
							sleep(5)
							if(usr.cancast==1)
								usr.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(usr.turn==1)
							usr.cancast=1
							for(var/obj/hud/battle/topmen/H in usr.client.screen)
								del H
							usr.gone=1
							usr<<sound('choose.wav')
							usr.overlays-=/obj/selectarrow
							usr.commandremove()
							usr.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					return
			else
				usr<<"You dont have the right type of weapon equiped to use this skill!"
	Arrow_Flurry
		icon='skills.dmi'
		icon_state="arrowflurry"
		battleuseable="Yes"
		info="Attacks all enemies with a flurry of arrows"
		manacost=10
		suffix="10 MP"
		verb/Use()
			heresthespot
			if(usr.weapontype=="Shoot")
				if(usr.mp>=src.manacost)
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.z==2)
							usr.turn=0
							view()<<"[usr] fires a flurry of arrows at the enemy"
							usr.mp-=src.manacost
							var/target
							var/target1
							var/target2
							var/target3
							var/target4
							var/goodtarget=usr
							target1=usr.partyleader:player5
							target2=usr.partyleader:player6
							target3=usr.partyleader:player7
							target4=usr.partyleader:player8
							target=target1
							if(target1!=null)
								if(target1:hp>0)
									goto targetselected
							gettarget
							if(target==target1)
								target=target2
								if(target!=null)
									if(target:hp>0)
										goto targetselected
							if(target==target2)
								target=target3
								if(target!=null)
									if(target:hp>0)
										goto targetselected
							if(target==target3)
								target=target4
								if(target!=null)
									if(target:hp>0)
										goto targetselected
								else
									goto done
							targetselected
							flick("attack",usr)
							sleep(5)
							usr.damageshow=usr.str+rand(-1,2)-target:def+src.damplus
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							target:damageshow()
							usr.playsound='bow.wav'
							usr.playsound()
							target:hp-=usr.damageshow
							flick("damage",target)
							if(target:hp<=0)
								target:tempdeathcheck()
								goodtarget=target
							if(target!=target4)
								goto gettarget
							done
							sleep(5)
							if(usr.cancast==1)
								usr.cancast=0
								if(goodtarget:hp<=0)
									usr.partyleader:enemies+=1
								goodtarget:deathcheck()
							return
						else
							usr<<"This Techinque can only be used in battle!"
					else
						if(usr.turn==1)
							usr.cancast=1
							for(var/obj/hud/battle/topmen/H in usr.client.screen)
								del H
							usr.gone=1
							usr<<sound('choose.wav')
							usr.overlays-=/obj/selectarrow
							usr.commandremove()
							usr.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use this Technique during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					return
			else
				usr<<"You dont have the right type of weapon equiped to use this skill!"
	Mana_Blow
		icon='skills.dmi'
		icon_state="manablow"
		battleuseable="Yes"
		info="Charge your attack with Mana"
		manacost=0
		suffix="0 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.weapontype=="Smash")
				if(usr.mp>=src.manacost)
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.z==2)
							usr.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/attacke=input("How much MP will you use? [usr.mp] Max","Mana Blow")as num
							if(attacke>usr.mp||attacke<0)
								goto gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[usr] charges their staff with [attacke] Mana"
							usr.mp-=attacke
							sleep(5)
							flick("attack",usr)
							sleep(5)
							usr.playsound='paching.wav'
							usr.playsound()
							usr.damageshow=(attacke*3)-target:def+src.damplus
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							target:damageshow()
							target:hp-=usr.damageshow
							flick("damage",target)
							sleep(5)
							if(usr.cancast==1)
								usr.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(usr.turn==1)
							usr.cancast=1
							for(var/obj/hud/battle/topmen/H in usr.client.screen)
								del H
							usr.gone=1
							usr<<sound('choose.wav')
							usr.overlays-=/obj/selectarrow
							usr.commandremove()
							usr.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					return
			else
				usr<<"You dont have the right type of weapon equiped to use this skill!"

//hinder
	Paralyze
		icon='skills.dmi'
		icon_state="paralyze"
		battleuseable="Yes"
		info="Stops an enemy for 3 turns"
		manacost=15
		suffix="15 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						if(target:chartype=="Boss")
							usr<<"Immune!"
							goto endcast
						view()<<"[usr] casts [src] on [target]"
						target:paralyzed=3
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('paralyze.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("paralyze",SO)
						sleep(20)
						del SO
						endcast
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Stop
		icon='skills.dmi'
		icon_state="stop"
		battleuseable="Yes"
		info="Stops an enemy for 3 turns"
		manacost=15
		suffix="15 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						usr.icon_state="cast"
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						if(target:chartype=="Boss")
							usr<<"Immune!"
							goto endcast
						view()<<"[usr] casts [src] on [target]"
						target:stopped=3
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('stop.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("stop",SO)
						sleep(20)
						del SO
						endcast
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Poison
		icon='skills.dmi'
		icon_state="poison"
		battleuseable="Yes"
		info="Poison an enemy, continualy draining their HP"
		manacost=25
		suffix="25 MP"
		verb/Cast()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.icon_state="cast"
						usr.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						if(target:chartype=="Boss")
							usr<<"Immune!"
							goto endcast
						view()<<"[usr] casts [src] on [target]"
						target:poisoned=1
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('poison.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("poison",SO)
						sleep(20)
						del SO
						endcast
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
//other
	Hide
		icon='skills.dmi'
		icon_state="hide"
		battleuseable="Yes"
		info="Hide, causing enemy attacks to miss"
		manacost=10
		suffix="10 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						view()<<"[usr] hides in some near by bushes"
						usr.hiding=2
						usr.mp-=src.manacost
						view()<<sound('escape.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=usr:loc
						flick("hide",SO)
						sleep(5)
						usr.icon_state="invis"
						sleep(15)
						del SO
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							usr:deathcheck()
						return
					else
						usr<<"This skill can only be used in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Leech
		icon='skills.dmi'
		icon_state="leech"
		battleuseable="Yes"
		info="Steal HP from an enemy to heal yourself"
		manacost=20
		suffix="20 MP"
		verb/Cast()
			heresthespot
			if(usr.z!=2)
				usr<<"You cannot cast this spell out of battle!"
				return
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.icon_state="cast"
					usr.turn=0
					var/moblist=new/list()
					for(var/mob/M in view(10,usr))
						if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[usr] casts [src] on [target]"
					usr.damageshow=usr.mgc-target:mgcdef+rand(-1,2)+src.damplus
					if(usr.damageshow<=0)
						usr.damageshow=1
					if(usr.damageshow>9999)
						usr.damageshow=9999
					target:damageshow()
					target:hp-=usr.damageshow
					flick("damage",target)
					usr.mp-=src.manacost
					view()<<sound('absorb.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("animatedead",SO)
					sleep(20)
					del SO
					usr.healshow=usr.damageshow
					usr:hp+=usr.healshow
					if(usr:hp>usr:mhp)
						usr:hp=usr:mhp
					usr:healshow()
					usr.mp-=src.manacost
					view()<<sound('battlestart.wav')
					var/obj/SO1=new/obj/spellover
					SO1.loc=usr:loc
					flick("res",SO1)
					sleep(20)
					del SO1
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1)
						usr.cancast=0
						target:deathcheck()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Tame
		icon='skills.dmi'
		icon_state="tame"
		battleuseable="Yes"
		info="Tame an enemy to join your party"
		manacost=10
		suffix="10 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.z!=2)
				usr<<"You can only use tame during battles!"
				return
			if(usr.partyleader==usr)
				if(usr.player2==null||usr.player3==null||usr.player4==null)
					if(usr.mp>=src.manacost)
						if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
							var/tamed=rand(1,3)
							if(tamed==2)
								usr.icon_state="cast"
								var/moblist=new/list()
								for(var/mob/M in view(10,usr))
									if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
										moblist+=M
								gettarget
								var/NS=input("Select target to Tame","Tame Target")as null|anything in moblist
								if(NS==null)
									goto gettarget
								if(NS:chartype=="Boss")
									usr<<"Immune!"
									goto castdone
								if(NS:pvp==1)
									usr<<"You cant tame other players!"
									goto castdone
								NS:loc=usr.loc
								NS:partyleader=usr
								NS:party=1
								NS:owner=usr
								NS:locked=1
								NS:chartype="Just Tamed"
								usr.turn=0
								usr.party=1
								usr.verbs-=/mob/player/Party/verb/Leave_Party
								view()<<"[usr] tames [NS] into their party"
								usr.mp-=src.manacost
								if(usr.player5==NS)
									usr.player5=null
								if(usr.player6==NS)
									usr.player6=null
								if(usr.player7==NS)
									usr.player8=null
								if(usr.player8==NS)
									usr.player8=null
								usr.enemies-=1
								if(usr.player2==null)
									usr.player2=NS
									goto deathcheck
								if(usr.player3==null)
									usr.player3=NS
									goto deathcheck
								if(usr.player4==null)
									usr.player4=NS
									goto deathcheck
								deathcheck
								var/obj/SO=new/obj/spellover
								SO.loc=NS:loc
								flick("animatedead",SO)
								castdone
								spawn(20)
									if(usr.z==2)
										usr.icon_state="battle"
									else
										usr.icon_state=""
									del SO
									if(usr.cancast==1)
										usr.cancast=0
										NS:deathcheck()
							else
								view()<<"[usr] failed the tame!"
								usr.deathcheck()
						else
							if(usr.turn==1)
								usr.cancast=1
								for(var/obj/hud/battle/topmen/H in usr.client.screen)
									del H
								usr.gone=1
								usr<<sound('choose.wav')
								usr.overlays-=/obj/selectarrow
								usr.commandremove()
								usr.targeting=null
								goto heresthespot
								return
							else
								usr<<sound('no.wav')
								usr<<"You can only Tame during battle if it is your turn!"
					else
						usr<<sound('no.wav')
						usr<<"You dont have enough MP!"
						return
				else
					usr<<"Your party is already full!"
					return
			else
				usr<<"You must be the party leader to Tame"
				return

	Steal
		icon='skills.dmi'
		icon_state="steal"
		battleuseable="Yes"
		info="Steal items and gold from enemies"
		manacost=0
		suffix="0 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					usr.turn=0
					usr.icon_state="cast"
					var/moblist=new/list()
					for(var/mob/M in view(10,usr))
						if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
							moblist+=M
					gettarget
					var/target=input("Select target to steal from","Steal Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					if(target:chartype=="Boss")
						target:gold=0
					view()<<"[usr] steals [target:gold] gold from [target]"
					usr.gold+=target:gold
					target:gold=0
					sleep(10)
					if(usr.z==2)
						usr.icon_state="battle"
					else
						usr.icon_state=""
					if(usr.cancast==1||usr.z==2)
						usr.cancast=0
						if(usr.pvp==1)
							usr.pvpturncounter()
						else
							usr.turncounter()
					return
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only steal during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Taunt
		icon='skills.dmi'
		icon_state="taunt"
		battleuseable="Yes"
		info="Taunt an enemy so they only attack you"
		manacost=5
		suffix="5 MP"
		upgradable=1
		verb/Use()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						usr.icon_state="cast"
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select enemy to taunt","Taunt Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[usr] Taunts [target]"
						target:tauntedby=usr
						flick("damage",target)
						usr.mp-=src.manacost
						view()<<sound('battlestart.wav')
						sleep(10)
						if(usr.z==2)
							usr.icon_state="battle"
						else
							usr.icon_state=""
						if(usr.cancast==1)
							usr.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This skill can only be used in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Animate_Dead
		icon='skills.dmi'
		icon_state="animatedead"
		battleuseable="Yes"
		info="Creates an undead party member to join your party"
		manacost=15
		suffix="15 MP"
		upgradable=1
		verb/Cast()
			heresthespot
			if(usr.partyleader==usr)
				if(usr.player2==null||usr.player3==null||usr.player4==null)
					if(usr.mp>=src.manacost)
						usr.icon_state="cast"
						var/mob/NS=new/mob/teamate/Skeleton
						if(src.name=="Animate Dead")
							NS=new/mob/teamate/Skeleton
						else
							NS=new/mob/teamate/Fairy
						NS.loc=usr.loc
						NS.partyleader=usr
						NS.party=1
						NS.owner=usr
						NS.locked=1
						if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
							usr.turn=0
							usr.party=1
							usr.verbs-=/mob/player/Party/verb/Leave_Party
							if(src.name=="Animate Dead")
								view()<<"[usr] forges some nearby spirits in a Skeleton"
							else
								view()<<"[usr] summons a Fairy to join their party"
							usr.mp-=src.manacost
							var/obj/SO=new/obj/spellover
							SO.loc=NS:loc
							flick("animatedead",SO)
							spawn(20)
								if(usr.z==2)
									usr.icon_state="battle"
								else
									usr.icon_state=""
								del SO
								if(usr.cancast==1)
									usr.cancast=0
									usr:deathcheck()
							if(usr.player2==null)
								usr.player2=NS
								return
							if(usr.player3==null)
								usr.player3=NS
								return
							if(usr.player4==null)
								usr.player4=NS
								return
						else
							if(usr.turn==1)
								usr.cancast=1
								for(var/obj/hud/battle/topmen/H in usr.client.screen)
									del H
								usr.gone=1
								usr<<sound('choose.wav')
								usr.overlays-=/obj/selectarrow
								usr.commandremove()
								usr.targeting=null
								goto heresthespot
								return
							else
								usr<<sound('no.wav')
								usr<<"You can only cast spells during battle if it is your turn!"
					else
						usr<<sound('no.wav')
						usr<<"You dont have enough MP!"
						return
				else
					usr<<"Your party is already full!"
			else
				usr<<"You must be the party leader to cast this spell"

//summons
	Magus
		icon='skills.dmi'
		icon_state="summon"
		battleuseable="Yes"
		info="Summon Magus, fire damage to all enemies"
		manacost=10
		suffix="10 MP"
		verb/Summon()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						usr.icon_state="cast"
						view()<<"[usr] summons [src]"
						usr.mp-=src.manacost
						var/mob/summoned=new/mob/Random/Magus
						summoned.loc=locate(usr.x-1,usr.y,usr.z)
						flick("magus",summoned)
						var/target
						var/target1
						var/target2
						var/target3
						var/target4
						var/goodtarget=usr
						target1=usr.partyleader:player5
						target2=usr.partyleader:player6
						target3=usr.partyleader:player7
						target4=usr.partyleader:player8
						target=target1
						if(target1!=null)
							if(target1:hp>0)
								goto targetselected
						gettarget
						if(target==target1)
							target=target2
							if(target!=null)
								if(target:hp>0)
									goto targetselected
						if(target==target2)
							target=target3
							if(target!=null)
								if(target:hp>0)
									goto targetselected
						if(target==target3)
							target=target4
							if(target!=null)
								if(target:hp>0)
									goto targetselected
							else
								goto done
						targetselected
						usr.damageshow=usr.mgc+rand(-1,2)-target:mgcdef+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						flick("damage",target)
						view()<<sound('fire.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("fire",SO)
						sleep(20)
						del SO
						if(target:hp<=0)
							target:tempdeathcheck()
							goodtarget=target
						if(target!=target4)
							goto gettarget
						done
						if(usr.cancast==1)
							if(usr.z==2)
								usr.icon_state="battle"
							else
								usr.icon_state=""
							del summoned
							usr.cancast=0
							if(goodtarget:hp<=0)
								usr.partyleader:enemies+=1
							goodtarget:deathcheck()
						return
					else
						usr<<"This summon can only be called in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only call summons during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return
	Snowman
		icon='skills.dmi'
		icon_state="summon"
		battleuseable="Yes"
		info="Summon Snowman, ice damage to all enemies"
		manacost=25
		suffix="25 MP"
		verb/Summon()
			heresthespot
			if(usr.mp>=src.manacost)
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.z==2)
						usr.turn=0
						usr.icon_state="cast"
						view()<<"[usr] summons [src]"
						usr.mp-=src.manacost
						var/mob/summoned=new/mob/Random/Snowman
						summoned.loc=locate(usr.x-1,usr.y,usr.z)
						var/target
						var/target1
						var/target2
						var/target3
						var/target4
						var/goodtarget=usr
						target1=usr.partyleader:player5
						target2=usr.partyleader:player6
						target3=usr.partyleader:player7
						target4=usr.partyleader:player8
						target=target1
						if(target1!=null)
							if(target1:hp>0)
								goto targetselected
						gettarget
						if(target==target1)
							target=target2
							if(target!=null)
								if(target:hp>0)
									goto targetselected
						if(target==target2)
							target=target3
							if(target!=null)
								if(target:hp>0)
									goto targetselected
						if(target==target3)
							target=target4
							if(target!=null)
								if(target:hp>0)
									goto targetselected
							else
								goto done
						targetselected
						usr.damageshow=(usr.mgc*2)+rand(-1,2)-target:mgcdef+src.damplus
						if(usr.damageshow<=0)
							usr.damageshow=1
						if(usr.damageshow>9999)
							usr.damageshow=9999
						target:damageshow()
						target:hp-=usr.damageshow
						flick("damage",target)
						view()<<sound('glass.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("iceshard",SO)
						sleep(20)
						del SO
						if(target:hp<=0)
							target:tempdeathcheck()
							goodtarget=target
						if(target!=target4)
							goto gettarget
						done
						if(usr.cancast==1)
							if(usr.z==2)
								usr.icon_state="battle"
							else
								usr.icon_state=""
							del summoned
							usr.cancast=0
							if(goodtarget:hp<=0)
								usr.partyleader:enemies+=1
							goodtarget:deathcheck()
						return
					else
						usr<<"This summon can only be called in battle!"
				else
					if(usr.turn==1)
						usr.cancast=1
						for(var/obj/hud/battle/topmen/H in usr.client.screen)
							del H
						usr.gone=1
						usr<<sound('choose.wav')
						usr.overlays-=/obj/selectarrow
						usr.commandremove()
						usr.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only call summons during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				return

mob
	proc
		chakra()
			if(src!=null)
				if(src.hp<=0)
					usr.healshow=0
				src:hp+=usr.healshow
				src:healshow()
				view()<<sound('battlestart.wav')
				var/obj/SO=new/obj/spellover
				SO.loc=src:loc
				flick("res",SO)
				if(src:hp>src:mhp)
					src:hp=src:mhp
				sleep(20)
				del SO