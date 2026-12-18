//party verbs
mob/player/Party/verb
	Unlock()
		usr.locked=0
		usr.verbs-=/mob/player/Party/verb/Unlock
		usr.verbs+=/mob/player/Party/verb/Lock
		usr<<"Your party has been Unlocked"
		return
	Lock()
		usr.locked=1
		usr.verbs+=/mob/player/Party/verb/Unlock
		usr.verbs-=/mob/player/Party/verb/Lock
		usr<<"Your party has been Locked"
		return

	Leave_Party()
		if(usr.hp<=0)
			usr<<"You cant do this when you're dead!"
			return
		if(usr.party!=null||usr.party==null)
			if(usr.z!=2)
				usr<<"You have left the party"
				usr.partyleader<<"[usr] has left the party"
				usr.party=null
				usr.movable=0
				usr.density=1
				usr.verbs+=/mob/player/Party/verb/Join
				usr.verbs+=/mob/player/Party/verb/Unlock
				usr.verbs-=/mob/player/Party/verb/Leave_Party
				if(usr.partyleader==null)
					usr.partyleader=usr
				if(usr.partyleader!=usr)
					if(usr.partyleader:player2==usr)
						usr.partyleader:player2=usr.partyleader:player3
						usr.partyleader:player3=usr.partyleader:player4
						usr.partyleader:player4=null
						goto next
					if(usr.partyleader:player3==usr)
						usr.partyleader:player3=usr.partyleader:player4
						usr.partyleader:player4=null
						goto next
					if(usr.partyleader:player4==usr)
						usr.partyleader:player4=null
						goto next
				if(usr.partyleader==usr)
					if(usr.player3!=null)
						usr.player3:partyleader=usr:player2
					if(usr.player4!=null)
						usr.player4:partyleader=usr:player2
					if(usr.player2!=null)
						usr.player2:partyleader=usr:player2
						usr.player2:player2=usr.player3
						usr.player2:player3=usr.player4
						usr.player2:player4=null
						usr.player2:movable=0
						usr.player2:density=1
						if(usr.player2:player2==null)
							usr.player2:party=null
				next
				if(usr.partyleader:player2==null)
					usr.partyleader:party=null
				usr.partyleader=usr
				if(usr.turn==1)
					if(usr.pvp==1)
						usr.pvpturncounter()
					else
						usr.turncounter()
			else
				usr<<"Wait untill the battle is over!"
	Join()
		for(var/mob/M in get_step(usr,usr.dir))
			if(usr.partyleader==usr&&usr.player2==null)
				if(M.key)
					if(M.locked==0)
						if(M.partyleader==M)
							if(M.player2==null)
								M.player2=usr
								M.party=1
								usr.party=1
								usr.partyleader=M
								usr.groupstart()
								M<<"[usr] has joined the party"
								usr<<"You have joined the party"
								usr.locked=1
								usr.verbs-=/mob/player/Party/verb/Join
								usr.verbs-=/mob/player/Party/verb/Lock
								usr.verbs-=/mob/player/Party/verb/Unlock
								usr.verbs+=/mob/player/Party/verb/Leave_Party
								M.verbs-=/mob/player/Party/verb/Leave_Party
								return
							if(M.player3==null)
								M.player3=usr
								M.party=1
								usr.party=1
								usr.partyleader=M
								usr.groupstart()
								M<<"[usr] has joined the party"
								usr<<"You have joined the party"
								usr.locked=1
								usr.verbs-=/mob/player/Party/verb/Join
								usr.verbs-=/mob/player/Party/verb/Lock
								usr.verbs-=/mob/player/Party/verb/Unlock
								usr.verbs+=/mob/player/Party/verb/Leave_Party
								return
							if(M.player4==null)
								M.player4=usr
								M.party=1
								usr.party=1
								usr.partyleader=M
								usr.groupstart()
								M<<"[usr] has joined the party"
								usr<<"You have joined the party"
								usr.locked=1
								usr.verbs-=/mob/player/Party/verb/Join
								usr.verbs-=/mob/player/Party/verb/Lock
								usr.verbs-=/mob/player/Party/verb/Unlock
								usr.verbs+=/mob/player/Party/verb/Leave_Party
								return
							else
								usr<<"Cannot join party (Party Full)"
					else
						usr<<"Cannot join party (Party Locked)"
				else
					usr<<"Cannot Join Party (NPC)"
			else
				usr<<"Cannot Join Party (Already in a Party)"
//verbs
obj/goldbag
	icon='extra.dmi'
	icon_state="bag"
mob/player/verb
	Transfer_Gold()
		var/goldlist=new/list()
		for(var/mob/M in world)
			if(M.key)
				goldlist+=M
		var/tot=input("Send to who?","Transfer Gold")as anything in goldlist
		if(tot==null||tot:firstmovieseen==0||usr.firstmovieseen==0)
			usr<<"Gold cannot be sent untill the tutorial is complete!"
			return
		var/much=input("Send how much Gold to [tot]","Transfer Gold")as num
		much=round(much)
		if(much>usr.gold||much<0)
			usr<<"You cant send this amount!"
			usr<<sound('no.wav')
			return
		else
			usr.gold-=much
			tot:gold+=much
			var/goldi=new/obj/goldbag
			usr<<"\icon[goldi] [much] gold sent to [tot]"
			tot<<"\icon[goldi] [usr] has sent you [much] gold"
			del goldi

	Who()
		var/onlinez=0
		//gmz
		onlinez=0
		for(var/mob/M in world)
			if(M.key&&M.GM>0)
				onlinez+=1
		usr<<"<b>[onlinez] GMs Online:</b>"
		for(var/mob/M in world)
			if(M.key&&M.GM>0)
				usr<<" \icon[M] {[M.gmjob]}	[M.name]	([M.key])"
		//players
		onlinez=0
		for(var/mob/M in world)
			if(M.key&&M.GM<=0)
				onlinez+=1
		usr<<"<b>[onlinez] Players Online:</b>"
		for(var/mob/M in world)
			if(M.key&&M.GM<=0)
				usr<<" \icon[M] {[M.level]}	[M.name]	([M.key])"
		onlinez=0
		for(var/mob/M in world)
			if(M.key)
				onlinez+=1
		usr<<"<b>[onlinez] People Total</b>"
	Options()
		switch(input("What will you be chaning?","Options")in list("View Server Info","View Forums","Change Description","Toggle NPC Control","Toggle OOC","Auto Save","Delete File","Toggle Sound","Message Speed","Fix Overlays","Credits","Command Text","Cancel"))
			if("View Server Info")
				usr<<"Hosted by: [host]"
				usr<<"Reboots every: [reboottime/10/60/60] hours"
				usr<<"Players: [totalplayers]"
				usr<<"Player Limit: [maxplayers]"
			if("View Forums")
				usr << link("http://straygames.forumer.com")
			if("Change Description")
				usr.playerdescription=input("What would you like your new description to be?","Change Description","[usr.playerdescription]")
			if("Toggle OOC")
				if(usr.oocon==1)
					usr.oocon=0
					usr<<"The OOC Channel has been turned off"
					return
				if(usr.oocon==0)
					usr.oocon=1
					usr<<"You can now hear and use the OOC channel"
					return
			if("Toggle NPC Control")
				switch(alert("Switch to what?","NPC Player Control","On","Off","Help"))
					if("On")
						usr.npccontrol=1
						usr<<"You will now automatically attack during battles"
					if("Off")
						usr.npccontrol=0
						usr<<"You will now control yourself in battle"
					else
						usr<<""
						usr<<"<b>NPC Control:</b> Use this to change wether you control yourself in battle, Turning it on will cause you to auto attack on your turn."
						usr<<""
			if("Delete File")
				delstart
				var/Cancel="Cancel"
				var/list/characters = usr.CharacterList()
				var/list/menu = new()
				menu += characters
				menu += Cancel
				var/result = input("Delete Character", "Firsthand Reality") in menu
				if(result==Cancel)
					return
				var/firstletter=copytext(src.ckey, 1, 2)
				var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
				F.dir.Remove("/[ckey]/[result]")
				goto delstart
			if("Command Text")
				usr.client.command_text=input("What will your default command be?","Command Text","[usr.client.command_text]")
			if("Toggle Sound")
				if(usr.music==1)
					usr.music=0
					usr<<sound(null)
					usr<<"Sound has been turned off!"
					return
				if(usr.music==0)
					usr.music=1
					usr<<sound(usr.song,1)
					usr<<"Sound has been turned on."
					return
			if("Message Speed")
				switch(alert(usr,"Select Message Speed","Message Speed","Slow","Normal","Fast"))
					if("Slow")
						usr.textspeed=3
						usr<<"Message Speed set to slow."
					if("Normal")
						usr.textspeed=1
						usr<<"Message Speed set to normal."
					if("Fast")
						usr.textspeed=0
						usr<<"Message Speed set to fast."
			if("Fix Overlays")
				usr.fixoverlays()
				if(usr.savedplayer1!=null)
					usr.savedplayer1:fixoverlays()
				if(usr.savedplayer2!=null)
					usr.savedplayer2:fixoverlays()
				if(usr.savedplayer3!=null)
					usr.savedplayer3:fixoverlays()
				if(usr.savedplayer4!=null)
					usr.savedplayer4:fixoverlays()
				if(usr.savedplayer5!=null)
					usr.savedplayer5:fixoverlays()
			if("Credits")
				usr<<"©redits"
				usr<<"Owner/Programmer/Iconer/Mapper: Strai"
				usr<<"Source: Strai/Falacy"
				usr<<"Title Screens: Vegita3001"
				usr<<"Additional Icons: RPG Maker 2k, Strai, and CT"
			if("Auto Save")
				switch(alert(usr,"Auto Save On/Off","Toggle Auto Save","On","Off","Help"))
					if("On")
						usr.autosave=1
						usr<<"Auto Save has been enabled"
					if("Off")
						usr.autosave=0
						usr<<"Auto Save has been disabled"
					if("Help")
						usr<<"Turning the Auto Save on will make your character automatically save when you log out of the game"
						if(usr.autosave==1)
							usr<<"You currently have it turned on"
						else
							usr<<"You currently have it turned off"
	OOC(t as text)
		if(usr.oocon!=1)
			usr<<"Your OOC chat is currently Disabled!"
			return
		if(usr!=null)
			if(t=="")
				return
			if(t==usr.lastsay)
				usr<<"No need to repeat yourself"
				return
			if(t==usr.lastlastsay&&usr.lastsay==usr.lastlastsay&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr<<"You have been unmuted"
				usr.mute=0
				return
			if(usr.saycount>=3&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr<<"You have been unmuted"
				usr.mute=0
				return
			if(usr.mute==0)
				t=copytext(t,1,500)
				usr.saycount+=1
				usr.saying+=1
				usr.lastlastsay=usr.lastsay
				usr.lastsay=t
				for(var/mob/M in world)
					if(M.key)
						if(M.oocon==1)
							M<<" \icon[usr] <b>[html_encode(usr)]: </B>[html_encode(t)]"
				sleep(20)
				usr.saycount-=1
				return
			else
				usr<<"You are muted!"
	Party_Say(t as text)
		if(usr.partyleader!=null)
			usr.partyleader<<"[usr] tells the party: [t]"
		if(usr.partyleader:player2!=null)
			usr.partyleader:player2<<"[usr] tells the party: [t]"
		if(usr.partyleader:player3!=null)
			usr.partyleader:player3<<"[usr] tells the party: [t]"
		if(usr.partyleader:player4!=null)
			usr.partyleader:player4<<"[usr] tells the party: [t]"
	Challenge(/**/)
		set src in oview(1)
		if(src.z!=2&&src.z!=6&&src.key)
			if(usr!=usr.partyleader)
				usr<<"You must be the party leader to issue challenges"
				return
			if(src!=src.partyleader)
				usr<<"You may only issue challenges to party leaders"
				return
			switch(alert(src,"[usr] is challenging your party to a duel, do you accept?","Challenge","Accept","Decline"))
				if("Accept")
					if(usr.z!=2&&usr.z!=8)
						usr.lastx=usr.x
						usr.lasty=usr.y
						usr.lastz=usr.z
						usr.pvp=1
						usr.pvp1=usr
						usr.movable=1
						usr.pvp2=usr.player2
						usr.pvp3=usr.player3
						usr.pvp4=usr.player4
						usr.pvp5=src
						usr.pvp6=src.player2
						usr.pvp7=src.player3
						usr.pvp8=src.player4
						if(usr.player2!=null)
							usr.player2:pvpsetup()
						if(usr.player3!=null)
							usr.player3:pvpsetup()
						if(usr.player4!=null)
							usr.player4:pvpsetup()
						src.lastx=src.x
						src.lasty=src.y
						src.lastz=src.z
						src.pvp=1
						src.pvp1=usr
						src.movable=1
						src.pvp2=usr.player2
						src.pvp3=usr.player3
						src.pvp4=usr.player4
						src.pvp5=src
						src.pvp6=src.player2
						src.pvp7=src.player3
						src.pvp8=src.player4
						if(src.player2!=null)
							src.player2:pvpsetup()
						if(src.player3!=null)
							src.player3:pvpsetup()
						if(src.player4!=null)
							src.player4:pvpsetup()
						usr.pvpplacer()
						return
				else
					usr<<"[src] has fled from your challenge"
			return
	Emote(t as text)
		if(usr!=null)
			if(t=="")
				return
			if(t==usr.lastsay)
				usr<<"No need to repeat yourself."
				return
			if(t==usr.lastlastsay&&usr.lastsay==usr.lastlastsay&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr<<"You have been unmuted"
				usr.mute=0
				return
			if(usr.saycount>=3&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr<<"You have been unmuted"
				usr.mute=0
				return
			if(usr.mute==0)
				t=copytext(t,1,500)
				usr.saycount+=1
				usr.saying+=1
				usr.lastlastsay=usr.lastsay
				usr.lastsay=t
				view()<<"*[html_encode(usr)] [html_encode(t)]*"
				sleep(20)
				usr.saycount-=1
				return
			else
				usr<<"You are muted!"
	Say(t as text)
		if(usr!=null)
			if(t=="")
				return
			if(t==usr.lastsay)
				usr<<"No need to repeat yourself."
				return
			if(t==usr.lastlastsay&&usr.lastsay==usr.lastlastsay&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr<<"You have been unmuted"
				usr.mute=0
				return
			if(usr.saycount>=3&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr<<"You have been unmuted"
				usr.mute=0
				return
			if(usr.mute==0)
				t=copytext(t,1,500)
				usr.saycount+=1
				usr.saying+=1
				usr.lastlastsay=usr.lastsay
				usr.lastsay=t
				view()<<"<b>[html_encode(usr)] </B>says: [html_encode(t)]"
				sleep(20)
				usr.saycount-=1
				return
			else
				usr<<"You are muted!"
	/*Say(t as text)
		set desc="Limit of 34 characters..."
		if(t=="")
			for(var/O in usr.overlays)
				if(O:name=="character")
					usr.overlays-=O
			return
		if(t==usr.lastlastsay&&usr.mute==0)
			usr.mute=1
			world<<"[usr] has been auto muted"
			usr<<"You will be unmuted in 1 minute"
			sleep(60)
			usr.mute=0
			return
		if(usr.saycount>=5&&usr.mute==0)
			usr.mute=1
			world<<"[usr] has been auto muted"
			usr<<"You will be unmuted in 1 minute"
			sleep(60)
			usr.mute=0
			return
		if(usr.mute==0)
			usr.saycount+=1
			usr.saying+=1
			usr.lastlastsay=usr.lastsay
			usr.lastsay=t
			for(var/O in usr.overlays)
				if(O:name=="character")
					usr.overlays-=O
			var/number=0
			var/monkey=-68
			var/firstpos=1
			var/beaver=34
			usr.overlays+=new/obj/text/tl
			usr.overlays+=new/obj/text/tm1
			usr.overlays+=new/obj/text/tm2
			usr.overlays+=new/obj/text/tm3
			usr.overlays+=new/obj/text/tr
			usr.overlays+=new/obj/text/talk
			thingerstart
			var/obj/N=new/obj/text/character
			N.icon_state=copytext(t,firstpos,firstpos+1)
			firstpos+=1
			monkey+=8
			N.pixel_x=monkey
			N.pixel_y=beaver
			usr.overlays+=N
			number+=1
			if(number<=16)
				sleep(1)
				goto thingerstart
			else
				if(number<=33)
					if(monkey==68)
						monkey=-68
					beaver=20
					sleep(1)
					goto thingerstart
			sleep(100)
			usr.saying-=1
			if(usr.saying<=0)
				for(var/O in usr.overlays)
					if(O:name=="character")
						usr.overlays-=O
			sleep(20)
			usr.saycount-=1
			return
		else
			usr<<"You are muted!"*/

mob/player/Stat()
	if(src!=null)
		var/inventoryitems=0
		for(var/O in src.inventory)
			inventoryitems+=1
		var/spellcount=0
		for(var/O in src.spells)
			spellcount+=1
		var/fcallcount=0
		for(var/O in src.fcalls)
			fcallcount+=1
		var/techcount=0
		for(var/O in src.techs)
			techcount+=1
		if(inventoryitems>=1)
			statpanel("Pack")
			stat(src.inventory)
		if(src.shoping==1)
			statpanel("Shop")
			var/obj/N=new/obj/equipment/price
			stat(N)
			stat(src.shopstock)
		if(spellcount>=1)
			statpanel("Spells")
			stat(src.spells)
		if(fcallcount>=1)
			statpanel("Force Calls")
			stat(src.fcalls)
		if(techcount>=1)
			statpanel("Techs")
			stat(src.techs)
		statpanel("Party")
		stat("Current Party")
		if(src.partyleader!=null)
			stat(src.partyleader)
			stat(src.partyleader:player2)
			stat(src.partyleader:player3)
			stat(src.partyleader:player4)
		stat("----- ----- ----- ----- -----")
		stat("Saved Members")
		stat(src.savedplayer1)
		stat(src.savedplayer2)
		stat(src.savedplayer3)
		stat(src.savedplayer4)
		stat(src.savedplayer5)
		stat(src.savedplayer6)
		stat(src.savedplayer7)
		stat(src.savedplayer8)

mob/proc/groupstart()
	src.loc=src.partyleader:loc
	src.density=0
	src.movable=1

//caterpillar
client
	Move()
		usr.shoping=0
		usr.contents-=usr.shopstock
		usr.shopstock=new/list()
		var/p1last=usr.loc
		var/p2last=usr.loc
		var/p3last=usr.loc
		var/p1dir=usr.dir
		var/p2dir=usr.dir
		var/p3dir=usr.dir
		if(usr.player2!=null)
			p2dir=usr.player2:dir
			p2last=usr.player2:loc
			usr.player2:dir=p1dir
			usr.player2:loc=p1last
			usr.player2:shoping=0
			usr.player2:contents-=usr.player2:shopstock
			usr.player2:shopstock=new/list()
		if(usr.player3!=null)
			p3dir=usr.player3:dir
			p3last=usr.player3:loc
			usr.player3:dir=p2dir
			usr.player3:loc=p2last
			usr.player3:shoping=0
			usr.player3:contents-=usr.player3:shopstock
			usr.player3:shopstock=new/list()
		if(usr.player4!=null)
			usr.player4:dir=p3dir
			usr.player4:loc=p3last
			usr.player4:shoping=0
			usr.player4:contents-=usr.player4:shopstock
			usr.player4:shopstock=new/list()
		..()
//movement stop
client.Move()
	if(usr.movable==0)
		return..()
	else
		return
obj/text
	character
		name="character"
		icon='alphabet.dmi'
		icon_state=""
		layer=MOB_LAYER+13
	tl
		name="character"
		icon='alphabet.dmi'
		icon_state="tl"
		pixel_x=-60
		pixel_y=19
		layer=MOB_LAYER+12
	tm1
		name="character"
		icon='alphabet.dmi'
		icon_state="tm"
		pixel_x=-28
		pixel_y=19
		layer=MOB_LAYER+12
	tm2
		name="character"
		icon='alphabet.dmi'
		icon_state="tm"
		pixel_x=4
		pixel_y=19
		layer=MOB_LAYER+12
	tm3
		name="character"
		icon='alphabet.dmi'
		icon_state="tm"
		pixel_x=36
		pixel_y=19
		layer=MOB_LAYER+12
	tr
		name="character"
		icon='alphabet.dmi'
		icon_state="tr"
		pixel_x=68
		pixel_y=19
		layer=MOB_LAYER+12
	talk
		name="character"
		icon='alphabet.dmi'
		icon_state="talk"
		pixel_x=28
		pixel_y=-4
		layer=MOB_LAYER+11

mob
	proc
		fixoverlays(/**/)
			if(src!=null)
				src.overlays=new/list()
				src.overlays+=src.underwearoverlay
				src.overlays+=src.pantsoverlay
				src.overlays+=src.handsoverlay
				src.overlays+=src.feetoverlay
				src.overlays+=src.armoroverlay
				src.overlays+=src.headoverlay
				src.overlays+=src.accoverlay
				src.overlays+=src.hairover
				src.overlays+=src.weaponoverlay
				src.overlays+=src.shieldoverlay
				if(src.race=="Darkling"&&src.sex=="Male")
					src.overlays+=new/obj/wings
				if(src.race=="Pantere")
					src.overlays+=new/obj/tail
				src.overlays+=new/obj/castenergy
				var/namelist=new/list()
				var/spot=0
				var/endcheck=0
				var/letters=0
				var/maxletters=0
				poinker
				spot+=1
				var/newletter=copytext(src.name,spot,spot+1)
				namelist+=newletter
				if(newletter!="")
					if(endcheck>0)
						endcheck=0
					goto poinker
				else
					endcheck+=1
					if(endcheck<=1)
						goto poinker
				for(var/l in namelist)
					if(l!="")
						maxletters+=1
						letters+=1
				letters=letters/2
				letters=round(letters)
				var/leftspot=letters*-4
				letters=0
				leftspot-=4
				namer
				letters+=1
				leftspot+=4
				var/N=new/obj/name
				N:pixel_y=-12
				N:pixel_x=leftspot
				N:icon_state="[copytext(src.name,letters,letters+1)]"
				src.overlays+=N
				if(letters<maxletters)
					goto namer
