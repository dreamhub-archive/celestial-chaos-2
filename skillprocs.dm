mob
	verb
		Use_Skill()
			set src in oview()
			if(src.owner==usr)
				if(src.z!=8&&src.z!=8)
					src.teamateskillselect()
				else
					usr<<"Cant use skills from here!"
			else
				usr<<"You cant use their skills!"
mob
	proc
		scanproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.turn=0
					src.icon_state="cast"
					var/moblist=new/list()
					for(var/mob/M in view(10,usr))
						moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.mp-=5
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
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1||src.z==2)
						src.cancast=0
						if(src.pvp==1)
							src.pvpturncounter()
						else
							src.turncounter()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		meditateproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.turn=0
						src.icon_state="cast"
						view()<<"[src] enters a meditative state"
						view()<<sound('meditate.wav')
						src.hp+=round(src.mhp/rand(10,20))
						src.mp+=round(src.mmp/rand(10,20))
						if(src.hp>src.mhp)
							src.hp=src.mhp
						if(src.mp>src.mmp)
							src.mp=src.mmp
						var/obj/SO=new/obj/spellover
						SO.loc=src:loc
						flick("res",SO)
						sleep(20)
						del SO
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							src:deathcheck()
						return
					else
						usr<<"This skill can only be used in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()



//healing
		regenproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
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
						view()<<"[src] casts [usr.tempskillname] on [target]"
						target:poisoned=(-1)
						src.mp-=5
						view()<<sound('battlestart.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("res",SO)
						sleep(20)
						del SO
						endcast
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		resproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round(src.mgc+rand(-2,2))
					if(target:hp<=0)
						src.healshow=0
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		meresproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round(src.mgc*2+rand(-2,2))
					if(target:hp<=0)
						src.healshow=0
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		giresproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round(src.mgc*3+rand(-2,2))
					if(target:hp<=0)
						src.healshow=0
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		fullresproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round(target:mhp)
					if(target:hp<=0)
						src.healshow=0
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("res",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		revproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round(src.mgc+rand(-2,2))
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		merevproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round((src.mgc*2)+rand(-2,2))
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		girevproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=round((src.mgc*3)+rand(-2,2))
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		fullrevproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.healshow=target:mhp
					target:hp+=src.healshow
					if(target:hp>target:mhp)
						target:hp=target:mhp
					target:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		guardianangelproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view())
						if(M.chartype!="Monster")
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					target:guardianangel=1
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("rev",SO)
					sleep(20)
					del SO
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		sacrificeproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
						view()<<"[src] sacrifices themself"
						if(src.partyleader!=null)
							src.healshow=src.partyleader:mhp-src.partyleader:hp
							src.partyleader:hp+=src.healshow
							src.partyleader:healshow()
							view()<<sound('meditate.wav')
							var/obj/SO=new/obj/spellover
							SO.loc=src.partyleader:loc
							flick("res",SO)
							sleep(20)
							del SO
						if(src.partyleader:player2!=null)
							src.healshow=src.partyleader:player2:mhp-src.partyleader:player2:hp
							src.partyleader:player2:hp+=src.healshow
							src.partyleader:player2:healshow()
							var/obj/SO=new/obj/spellover
							SO.loc=src.partyleader:player2:loc
							flick("res",SO)
							sleep(20)
							del SO
						if(src.partyleader:player3!=null)
							src.healshow=src.partyleader:player3:mhp-src.partyleader:player3:hp
							src.partyleader:player3:hp+=src.healshow
							src.partyleader:player3:healshow()
							var/obj/SO=new/obj/spellover
							SO.loc=src.partyleader:player3:loc
							flick("res",SO)
							sleep(20)
							del SO
						if(src.partyleader:player4!=null)
							src.healshow=src.partyleader:player4:mhp-src.partyleader:player4:hp
							src.partyleader:player4:hp+=src.healshow
							src.partyleader:player4:healshow()
							var/obj/SO=new/obj/spellover
							SO.loc=src.partyleader:player4:loc
							flick("res",SO)
							sleep(20)
							del SO
						src.damageshow=src.mhp
						src.damageshow()
						src.hp=0
						sleep(5)
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							src.deathcheck()
					else
						usr<<"This Technique can only be used in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use techniques during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		chakraproc()
			heresthespot
			if(src.mp>=0)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.turn=0
						src.icon_state="cast"
						view()<<"[src] starts to glow"
						if(src.partyleader!=null)
							usr.healshow=round(src.partyleader:mhp/rand(10,20))
							src.partyleader:chakra()
						if(src.partyleader:player2!=null)
							usr.healshow=round(src.partyleader:player2:mhp/rand(10,20))
							src.partyleader:player2:chakra()
						if(src.partyleader:player3!=null)
							usr.healshow=round(src.partyleader:player3:mhp/rand(10,20))
							src.partyleader:player3:chakra()
						if(src.partyleader:player4!=null)
							usr.healshow=round(src.partyleader:player4:mhp/rand(10,20))
							src.partyleader:player4:chakra()
						sleep(5)
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							src.deathcheck()
					else
						usr<<"This Technique can only be used in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use techniques during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

//damage
		backstabproc()
			if(src.hiding<=0)
				usr<<"You need to use Hide first!"
				usr<<sound('no.wav')
				return
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for skill","Skill Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[src] sneaks up and stabs their weapon through [target]"
						src.damageshow=(2*src.str)-target:def+rand(-1,2)
						if(src.damageshow<=0)
							src.damageshow=1
						if(src.damageshow>9999)
							src.damageshow=9999
						target:damageshow()
						target:hp-=src.damageshow
						src.mp-=5
						view()<<sound('attack.wav')
						sleep(5)
						flick("attack",src)
						sleep(5)
						flick("damage",target)
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This skill can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		fireproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[src] casts [usr.tempskillname] on [target]"
						src.damageshow=src.mgc-target:mgcdef+rand(-1,2)
						if(src.damageshow<=0)
							src.damageshow=1
						if(src.damageshow>9999)
							src.damageshow=9999
						target:damageshow()
						target:hp-=src.damageshow
						flick("damage",target)
						src.mp-=5
						view()<<sound('fire.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("fire",SO)
						sleep(20)
						del SO
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		iceshardproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[src] casts [usr.tempskillname] on [target]"
						src.damageshow=(src.mgc*2)-target:mgcdef+rand(-1,2)
						if(src.damageshow<=0)
							src.damageshow=1
						if(src.damageshow>9999)
							src.damageshow=9999
						target:damageshow()
						target:hp-=src.damageshow
						flick("damage",target)
						src.mp-=5
						view()<<sound('glass.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("iceshard",SO)
						sleep(20)
						del SO
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		rayproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[src] casts [usr.tempskillname] on [target]"
						src.damageshow=src.mgc-target:mgcdef+rand(-1,2)
						if(src.damageshow<=0)
							src.damageshow=1
						if(src.damageshow>9999)
							src.damageshow=9999
						target:damageshow()
						target:hp-=src.damageshow
						flick("damage",target)
						src.mp-=5
						view()<<sound('battlestart.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("ray",SO)
						sleep(20)
						del SO
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		holyproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select target for spell","Spell Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[src] casts [usr.tempskillname] on [target]"
						src.damageshow=(src.mgc*2)-target:mgcdef+rand(-1,2)
						if(src.damageshow<=0)
							src.damageshow=1
						if(src.damageshow>9999)
							src.damageshow=9999
						target:damageshow()
						target:hp-=src.damageshow
						flick("damage",target)
						src.mp-=5
						view()<<sound('battlestart.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("ray",SO)
						sleep(20)
						del SO
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return

		slashproc()
			heresthespot
			var/checked=0
			if(src.weapontype=="Slash")
				if(src.class=="Samurai")
					if(src.hp<5)
						usr<<"Not enough HP!"
						return
					else
						checked=1
				if(src.mp>=5||checked==1)
					if(src.z!=2||(src.turn==1&&src.cancast==1))
						if(src.z==2)
							src.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[src] slashes wildly at [target]"
							if(src.class=="Samurai")
								src.hp-=5
							else
								src.mp-=5
							sleep(5)
							flick("attack",src)
							sleep(5)
							src.playsound='attack.wav'
							src.playsound()
							src.damageshow=(src.str*2)-target:def+rand(-1,2)
							if(src.damageshow<=0)
								src.damageshow=1
							if(src.damageshow>9999)
								src.damageshow=9999
							target:damageshow()
							target:hp-=src.damageshow
							flick("damage",target)
							sleep(5)
							if(src.cancast==1)
								src.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(src.turn==1)
							src.cancast=1


							src.gone=1
							usr<<sound('choose.wav')
							src.overlays-=/obj/selectarrow

							src.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					src.teamateskillselect()
					return
			else
				src.teamateskillselect()
				usr<<"You dont have the right type of weapon equiped to use this skill!"
		twinslashproc()
			heresthespot
			var/checked=0
			if(src.weapontype=="Slash")
				if(src.class=="Samurai")
					if(src.hp<5)
						usr<<"Not enough HP!"
						return
					else
						checked=1
				if(src.mp>=5||checked==1)
					if(src.z!=2||(src.turn==1&&src.cancast==1))
						if(src.z==2)
							src.turn=0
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
							view()<<"[src] slashes wildly at [target]"
							sleep(5)
							flick("attack",src)
							sleep(5)
							src.playsound='attack.wav'
							src.playsound()
							src.damageshow=(src.str*2)-target:def+rand(-1,2)
							if(src.damageshow<=0)
								src.damageshow=1
							if(src.damageshow>9999)
								src.damageshow=9999
							target:damageshow()
							target:hp-=src.damageshow
							flick("damage",target)
							sleep(5)
							if(done<2)
								goto done
							if(src.class=="Samurai")
								src.hp-=5
							else
								src.mp-=5
							if(src.cancast==1)
								src.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(src.turn==1)
							src.cancast=1


							src.gone=1
							usr<<sound('choose.wav')
							src.overlays-=/obj/selectarrow

							src.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					src.teamateskillselect()
					return
			else
				src.teamateskillselect()
				usr<<"You dont have the right type of weapon equiped to use this skill!"
		peirceproc()
			heresthespot
			if(src.weapontype=="Shoot")
				if(src.mp>=5)
					if(src.z!=2||(src.turn==1&&src.cancast==1))
						if(src.z==2)
							src.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[src] fires an arrow through [target]'s Defense"
							src.mp-=5
							sleep(5)
							flick("attack",src)
							sleep(5)
							src.playsound='bow.wav'
							src.playsound()
							src.damageshow=(src.str)+rand(-1,2)
							if(src.damageshow<=0)
								src.damageshow=1
							if(src.damageshow>9999)
								src.damageshow=9999
							target:damageshow()
							target:hp-=src.damageshow
							flick("damage",target)
							sleep(5)
							if(src.cancast==1)
								src.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(src.turn==1)
							src.cancast=1


							src.gone=1
							usr<<sound('choose.wav')
							src.overlays-=/obj/selectarrow

							src.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					src.teamateskillselect()
					return
			else
				src.teamateskillselect()
				usr<<"You dont have the right type of weapon equiped to use this skill!"

		manashotproc()
			heresthespot
			if(src.weapontype=="Shoot")
				if(src.mp>=5)
					if(src.z!=2||(src.turn==1&&src.cancast==1))
						if(src.z==2)
							src.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/attacke=input("How much MP will you use? [src.mp] Max","Mana Shot")as num
							if(attacke>src.mp||attacke<0)
								goto gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[src] charges an arrow with [attacke] Mana"
							src.mp-=attacke
							sleep(5)
							flick("attack",src)
							sleep(5)
							src.playsound='bow.wav'
							src.playsound()
							src.damageshow=(attacke*3)-target:def
							if(src.damageshow<=0)
								src.damageshow=1
							if(src.damageshow>9999)
								src.damageshow=9999
							target:damageshow()
							target:hp-=src.damageshow
							flick("damage",target)
							sleep(5)
							if(src.cancast==1)
								src.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(src.turn==1)
							src.cancast=1


							src.gone=1
							usr<<sound('choose.wav')
							src.overlays-=/obj/selectarrow

							src.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					src.teamateskillselect()
					return
			else
				src.teamateskillselect()
				usr<<"You dont have the right type of weapon equiped to use this skill!"
		arrowflurryproc()
			heresthespot
			if(src.weapontype=="Shoot")
				if(src.mp>=5)
					if(src.z!=2||(src.turn==1&&src.cancast==1))
						if(src.z==2)
							src.turn=0
							view()<<"[src] fires a flurry of arrows at the enemy"
							src.mp-=5
							var/target
							var/target1
							var/target2
							var/target3
							var/target4
							var/goodtarget=usr
							target1=src.partyleader:player5
							target2=src.partyleader:player6
							target3=src.partyleader:player7
							target4=src.partyleader:player8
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
							flick("attack",src)
							sleep(5)
							src.damageshow=src.str+rand(-1,2)-target:def
							if(src.damageshow<=0)
								src.damageshow=1
							if(src.damageshow>9999)
								src.damageshow=9999
							target:damageshow()
							src.playsound='bow.wav'
							src.playsound()
							target:hp-=src.damageshow
							flick("damage",target)
							if(target:hp<=0)
								target:tempdeathcheck()
								goodtarget=target
							if(target!=target4)
								goto gettarget
							done
							sleep(5)
							if(src.cancast==1)
								src.cancast=0
								if(goodtarget:hp<=0)
									src.partyleader:enemies+=1
								goodtarget:deathcheck()
							return
						else
							usr<<"This Techinque can only be used in battle!"
					else
						if(src.turn==1)
							src.cancast=1


							src.gone=1
							usr<<sound('choose.wav')
							src.overlays-=/obj/selectarrow

							src.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use this Technique during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					src.teamateskillselect()
					return
			else
				src.teamateskillselect()
				usr<<"You dont have the right type of weapon equiped to use this skill!"
		manablowproc()
			heresthespot
			if(src.weapontype=="Smash")
				if(src.mp>=5)
					if(src.z!=2||(src.turn==1&&src.cancast==1))
						if(src.z==2)
							src.turn=0
							var/moblist=new/list()
							for(var/mob/M in view(10,usr))
								if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
									moblist+=M
							gettarget
							var/attacke=input("How much MP will you use? [src.mp] Max","Mana Blow")as num
							if(attacke>src.mp||attacke<0)
								goto gettarget
							var/target=input("Select target","Target")as null|anything in moblist
							if(target==null)
								goto gettarget
							view()<<"[src] charges their staff with [attacke] Mana"
							src.mp-=attacke
							sleep(5)
							flick("attack",src)
							sleep(5)
							src.playsound='paching.wav'
							src.playsound()
							src.damageshow=(attacke*3)-target:def
							if(src.damageshow<=0)
								src.damageshow=1
							if(src.damageshow>9999)
								src.damageshow=9999
							target:damageshow()
							target:hp-=src.damageshow
							flick("damage",target)
							sleep(5)
							if(src.cancast==1)
								src.cancast=0
								target:deathcheck()
							return
						else
							usr<<"This Technique can only be used in battle!"
					else
						if(src.turn==1)
							src.cancast=1


							src.gone=1
							usr<<sound('choose.wav')
							src.overlays-=/obj/selectarrow

							src.targeting=null
							goto heresthespot
							return
						else
							usr<<sound('no.wav')
							usr<<"You can only use techniques during battle if it is your turn!"
				else
					usr<<sound('no.wav')
					usr<<"You dont have enough MP!"
					src.teamateskillselect()
					return
			else
				src.teamateskillselect()
				usr<<"You dont have the right type of weapon equiped to use this skill!"

//hinder
		paralyzeproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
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
						view()<<"[src] casts [usr.tempskillname] on [target]"
						target:paralyzed=3
						flick("damage",target)
						src.mp-=5
						view()<<sound('paralyze.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("paralyze",SO)
						sleep(20)
						del SO
						endcast
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		stopproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.turn=0
						src.icon_state="cast"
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
						view()<<"[src] casts [usr.tempskillname] on [target]"
						target:stopped=3
						flick("damage",target)
						src.mp-=5
						view()<<sound('stop.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("stop",SO)
						sleep(20)
						del SO
						endcast
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		poisonproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.icon_state="cast"
						src.turn=0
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
						view()<<"[src] casts [usr.tempskillname] on [target]"
						target:poisoned=1
						flick("damage",target)
						src.mp-=5
						view()<<sound('poison.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=target:loc
						flick("poison",SO)
						sleep(20)
						del SO
						endcast
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This spell can only be cast in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
//other
		hideproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.turn=0
						view()<<"[src] hides in some near by bushes"
						src.hiding=2
						src.mp-=5
						view()<<sound('escape.wav')
						var/obj/SO=new/obj/spellover
						SO.loc=src:loc
						flick("hide",SO)
						sleep(5)
						src.icon_state="invis"
						sleep(15)
						del SO
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							src:deathcheck()
						return
					else
						usr<<"This skill can only be used in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		leechproc()
			heresthespot
			if(src.z!=2)
				usr<<"You cannot cast this spell out of battle!"
				return
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.icon_state="cast"
					src.turn=0
					var/moblist=new/list()
					for(var/mob/M in view(10,usr))
						if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
							moblist+=M
					gettarget
					var/target=input("Select target for spell","Spell Target")as null|anything in moblist
					if(target==null)
						goto gettarget
					view()<<"[src] casts [usr.tempskillname] on [target]"
					src.damageshow=src.mgc-target:mgcdef+rand(-1,2)
					if(src.damageshow<=0)
						src.damageshow=1
					if(src.damageshow>9999)
						src.damageshow=9999
					target:damageshow()
					target:hp-=src.damageshow
					flick("damage",target)
					src.mp-=5
					view()<<sound('absorb.wav')
					var/obj/SO=new/obj/spellover
					SO.loc=target:loc
					flick("animatedead",SO)
					sleep(20)
					del SO
					src.healshow=src.damageshow
					src:hp+=src.healshow
					if(src:hp>src:mhp)
						src:hp=src:mhp
					src:healshow()
					src.mp-=5
					view()<<sound('battlestart.wav')
					var/obj/SO1=new/obj/spellover
					SO1.loc=src:loc
					flick("res",SO1)
					sleep(20)
					del SO1
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1)
						src.cancast=0
						target:deathcheck()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only cast spells during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		tameproc()
			heresthespot
			if(src.z!=2)
				usr<<"You can only use tame during battles!"
				return
			if(src.partyleader==usr)
				if(usr.player2==null||usr.player3==null||usr.player4==null)
					if(src.mp>=5)
						if(src.z!=2||(src.turn==1&&src.cancast==1))
							var/tamed=rand(1,3)
							if(tamed==2)
								src.icon_state="cast"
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
								NS:loc=src.loc
								NS:partyleader=usr
								NS:party=1
								NS:owner=usr
								NS:locked=1
								NS:chartype="Just Tamed"
								src.turn=0
								src.party=1
								usr.verbs-=/mob/player/Party/verb/Leave_Party
								view()<<"[src] tames [NS] into their party"
								src.mp-=5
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
									if(src.z==2)
										src.icon_state="battle"
									else
										src.icon_state=""
									del SO
									if(src.cancast==1)
										src.cancast=0
										NS:deathcheck()
							else
								view()<<"[src] failed the tame!"
								src.deathcheck()
						else
							if(src.turn==1)
								src.cancast=1


								src.gone=1
								usr<<sound('choose.wav')
								src.overlays-=/obj/selectarrow

								src.targeting=null
								goto heresthespot
								return
							else
								usr<<sound('no.wav')
								usr<<"You can only Tame during battle if it is your turn!"
					else
						usr<<sound('no.wav')
						usr<<"You dont have enough MP!"
						src.teamateskillselect()
						return
				else
					usr<<"Your party is already full!"
					return
			else
				usr<<"You must be the party leader to Tame"
				return

		stealproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					src.turn=0
					src.icon_state="cast"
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
					view()<<"[src] steals [target:gold] gold from [target]"
					src.gold+=target:gold
					target:gold=0
					sleep(10)
					if(src.z==2)
						src.icon_state="battle"
					else
						src.icon_state=""
					if(src.cancast==1||src.z==2)
						src.cancast=0
						if(src.pvp==1)
							src.pvpturncounter()
						else
							src.turncounter()
					return
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only steal during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		tauntproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.turn=0
						src.icon_state="cast"
						var/moblist=new/list()
						for(var/mob/M in view(10,usr))
							if(M.chartype=="Monster"||M.chartype=="Boss"||M.pvp==1)
								moblist+=M
						gettarget
						var/target=input("Select enemy to taunt","Taunt Target")as null|anything in moblist
						if(target==null)
							goto gettarget
						view()<<"[src] Taunts [target]"
						target:tauntedby=src
						flick("damage",target)
						src.mp-=5
						view()<<sound('battlestart.wav')
						sleep(10)
						if(src.z==2)
							src.icon_state="battle"
						else
							src.icon_state=""
						if(src.cancast==1)
							src.cancast=0
							target:deathcheck()
						return
					else
						usr<<"This skill can only be used in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only use skills during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return
		animatedeadproc()
			heresthespot
			if(src.partyleader==usr)
				if(usr.player2==null||usr.player3==null||usr.player4==null)
					if(src.mp>=5)
						src.icon_state="cast"
						var/mob/NS=new/mob/teamate/Skeleton
						NS.loc=src.loc
						NS.partyleader=usr
						NS.party=1
						NS.owner=usr
						NS.locked=1
						if(src.z!=2||(src.turn==1&&src.cancast==1))
							src.turn=0
							src.party=1
							src.verbs-=/mob/player/Party/verb/Leave_Party
							view()<<"[src] forges some nearby spirits in a Skeleton"
							src.mp-=5
							var/obj/SO=new/obj/spellover
							SO.loc=NS:loc
							flick("animatedead",SO)
							spawn(20)
								if(src.z==2)
									src.icon_state="battle"
								else
									src.icon_state=""
								del SO
								if(src.cancast==1)
									src.cancast=0
									src:deathcheck()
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
							if(src.turn==1)
								src.cancast=1


								src.gone=1
								usr<<sound('choose.wav')
								src.overlays-=/obj/selectarrow

								src.targeting=null
								goto heresthespot
								return
							else
								usr<<sound('no.wav')
								usr<<"You can only cast spells during battle if it is your turn!"
					else
						usr<<sound('no.wav')
						usr<<"You dont have enough MP!"
						src.teamateskillselect()
						return
				else
					usr<<"Your party is already full!"
			else
				usr<<"You must be the party leader to cast this spell"

//summons
		magusproc()
			heresthespot
			if(src.mp>=5)
				if(src.z!=2||(src.turn==1&&src.cancast==1))
					if(src.z==2)
						src.turn=0
						src.icon_state="cast"
						view()<<"[src] summons [usr.tempskillname]"
						src.mp-=5
						var/mob/summoned=new/mob/Random/Magus
						summoned.loc=locate(src.x-1,src.y,src.z)
						flick("magus",summoned)
						var/target
						var/target1
						var/target2
						var/target3
						var/target4
						var/goodtarget=usr
						target1=src.partyleader:player5
						target2=src.partyleader:player6
						target3=src.partyleader:player7
						target4=src.partyleader:player8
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
						src.damageshow=src.mgc+rand(-1,2)-target:mgcdef
						if(src.damageshow<=0)
							src.damageshow=1
						if(src.damageshow>9999)
							src.damageshow=9999
						target:damageshow()
						target:hp-=src.damageshow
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
						if(src.cancast==1)
							if(src.z==2)
								src.icon_state="battle"
							else
								src.icon_state=""
							del summoned
							src.cancast=0
							if(goodtarget:hp<=0)
								src.partyleader:enemies+=1
							goodtarget:deathcheck()
						return
					else
						usr<<"This summon can only be called in battle!"
				else
					if(src.turn==1)
						src.cancast=1


						src.gone=1
						usr<<sound('choose.wav')
						src.overlays-=/obj/selectarrow

						src.targeting=null
						goto heresthespot
						return
					else
						usr<<sound('no.wav')
						usr<<"You can only call summons during battle if it is your turn!"
			else
				usr<<sound('no.wav')
				usr<<"You dont have enough MP!"
				src.teamateskillselect()
				return