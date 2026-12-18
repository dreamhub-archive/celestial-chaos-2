//login/logout stuff
proc/statuschange()
	if(maxplayers>0)
		world.status="[host]'s Server [statusnote], Multi-Keying:[multikeying], Players: [totalplayers] of [maxplayers]"
	else
		world.status="[host]'s Server [statusnote], Multi-Keying:[multikeying], Players: [totalplayers]"
mob
	Login()
		if(usr==null)
			return
		if(usr.client==null)
			return
		if(usr.key in banned)
			usr<<"This key is currently banned from Firsthand Reality"
			usr<<"If you think you have been wrongly banned contact Ss4fofeta0"
			sleep(5)
			del usr
			return
		/*
		if(usr.client.address in banned)
			usr<<"You are currently banned from Firsthand Reality"
			usr<<"If you think you have been wrongly banned contact Strai"
			sleep(5)
			del usr
			return
		*/
		if(usr!=null)
			var/hostcheck=0
			for(var/mob/M in world)
				if(M.key)
					hostcheck+=1
			if(hostcheck==1&&host=="Nobody")
				host=usr.key
				statuschange()
			if(maxplayers>0)
				if(totalplayers>=maxplayers)
					usr<<"<font color=black>Sorry, this server is full"
					sleep(10)
					del usr
					return
			if(usr.key=="Strai")
				usr.GM=5
				usr.gmjob="Owner"
			if(usr.key=="Falacy")
				usr.GM=4
				usr.gmjob="Old Owner"
			if(usr.key=="CT")
				usr.gmjob="lvl 3 GM"
				usr.GM=3
			if(usr.key=="Vegita3001")
				usr.gmjob="Lvl 3 GM"
				usr.GM=3
			if(usr.key=="Ss4gogeta0")
				usr.gmjob="lvl 3 GM"
				usr.GM=3
			usr.GMcheck()
			/*
			for(var/mob/M in world)
				if(M.key)
					if(M!=null)
						if(M.client.address==usr.client.address)
							if(usr!=M)
								if(multikeying=="Off")
									usr<<"<font color=black>Sorry, Multi-Keying is disabled on this server"
									sleep(10)
									del usr
									return
								else
									world<<"[usr] is Multi-Keying with [M]"
			*/
			if(usr.logedoutinbattle==1)
				usr<<"Your HP and MP have been halved because you logged out during a battle!"
			usr.logedoutinbattle=0
			usr.turn=0
			usr.gone=0
			usr.cancast=0
			usr.saying=0
			usr.sight=0
			usr.hiding=0
			usr.targeting=null
			usr.talking=0
			usr.invisibility=0
			usr.battlefield=null
			if(usr.player5!=null)
				del usr.player5
			if(usr.player6!=null)
				del usr.player6
			if(usr.player7!=null)
				del usr.player7
			if(usr.player8!=null)
				del usr.player8
			usr.player2=null
			usr.player3=null
			usr.player4=null
			usr.player5=null
			usr.player6=null
			usr.player7=null
			usr.player8=null
			usr.pvp1=null
			usr.pvp2=null
			usr.pvp3=null
			usr.pvp4=null
			usr.pvp5=null
			usr.pvp6=null
			usr.pvp7=null
			usr.pvp8=null
			usr.pvp=0
			usr.battleset=0
			usr.stopped=0
			usr.paralyzed=0
			usr.saycount=0
			usr.shoping=0
			usr.contents-=usr.shopstock
			usr.shopstock=new/list()
			usr.density=1
			usr.icon_state=""
			usr.movable=0
			usr.locked=1
			usr.party=null
			usr.partyleader=usr
			usr.enemies=0
			usr.maxenemies=usr.enemies
			usr.client.view=6
			var/titlescreen=rand(1,2)
			if(titlescreen==1)
				usr.loc=locate(7,7,2)
				goto titleloaded
			if(titlescreen==2)
				usr.loc=locate(7,61,2)
				goto titleloaded
			else
				usr.loc=locate(7,7,2)
			titleloaded
			usr.verbs+=/mob/player/Party/verb/Unlock
			usr.verbs+=/mob/player/Party/verb/Join
			for(var/mob/M in world)
				if(M.name==usr.key)
					var/delcheck=0
					for(var/mob/P in world)
						if(P.key)
							if(M==P.savedplayer1||M==P.savedplayer2||M==P.savedplayer3||M==P.savedplayer4||M==P.savedplayer5||M==P.savedplayer6||M==P.savedplayer7||M==P.savedplayer8)
								delcheck+=1
					if(delcheck<=0)
						if(!M.key)
							del M
			if(usr.loading==1)
				usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
				if(usr.lastz==6)
					usr.loc=locate(6,16,3)
					usr.firstmovieseen=0
					usr<<"It appears you logged out during a Cut-Scene, cast Recall to restart this scene."
				if(usr.music==1)
					usr<<sound(usr.song,1)
				else
					usr<<sound(null)
				if(usr.partner==null||usr.savedplayer1==null)
					var/no=new/mob/partner
					usr.partner=no
					usr.savedplayer1=usr.partner
					for(var/mob/G in world)
						if(G.key)
							if(G.GM>=4)
								G<<"<font color=black>[usr] had a null partner!"
				world<<"<b><font color=white>[usr] the [usr.race] [usr.class] has returned!</font>"
				return
			else
				playerlist+=usr.key
				if(usr.music==1)
					usr<<sound('intro.mid',1)
				else
					usr<<sound(null)
				usr.song='intro.mid'
				totalplayers+=1
				statuschange()
				world<<"<b><font color=white>[usr] has Arrived!</font>"
				alert(usr,"We are still Beta Testing, and the game is only about 10% complete right now, but there is still plenty to do, Please report any bugs you find on the forums, there is a link to them in the Options","Please Note:")
	Logout()
		if(usr==null)
			return
		for(var/mob/M in world)
			if(M.key==usr.key)
				return
			else
				totalplayers-=1
				statuschange()
				world << "<b><font color = white>[usr] has left.</font>"
				playerlist-=usr.key
				sleep(9)
				for(var/mob/OM in world)
					if(OM.owner==usr)
						if(!OM.key)
							OM:z=99
							OM:battlefield=null
					if(OM.attacker==usr)
						del OM
				sleep(1)
				del(usr)

mob/proc/baseskillcheck(/**/)
	//all
	if(src.level>=3)
		var/skillcount=0
		for(var/obj/skills/Scan/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Scan
			X:loc=src
			src.spells+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=7)
		var/skillcount=0
		for(var/obj/skills/Meditate/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Meditate
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	//Classes

	//Tamer
	if(src.class=="Tamer")
		var/skillcount=0
		for(var/obj/skills/Tame/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Tame
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	//Monk
	if(src.class=="Monk")
		var/skillcount=0
		for(var/obj/skills/Chakra/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Chakra
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	//samurai
	if(src.class=="Samurai")
		var/skillcount=0
		for(var/obj/skills/Slash/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Slash
			if(src.class=="Samurai")
				X:suffix="[X:manacost] HP"
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Samurai")
			var/skillcount=0
			for(var/obj/skills/Twin_Slash/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Twin_Slash
				if(src.class=="Samurai")
					X:suffix="[X:manacost] HP"
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//ninja
	if(src.class=="Ninja")
		var/skillcount=0
		for(var/obj/skills/Slash/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Slash
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Ninja")
			var/skillcount=0
			for(var/obj/skills/Hide/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Hide
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Ninja")
			var/skillcount=0
			for(var/obj/skills/Twin_Slash/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Twin_Slash
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//necromancer
	if(src.class=="Necromancer")
		var/skillcount=0
		for(var/obj/skills/Animate_Dead/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Animate_Dead
			X:loc=src
			src.spells+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Necromancer")
			var/skillcount=0
			for(var/obj/skills/Leech/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Leech
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Necromancer")
			var/skillcount=0
			for(var/obj/skills/Poison/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Poison
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=15)
		if(src.class=="Necromancer")
			var/skillcount=0
			for(var/obj/skills/Mana_Blow/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Mana_Blow
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//summoner
	if(src.class=="Summoner")
		var/skillcount=0
		for(var/obj/skills/Magus/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Magus
			X:loc=src
			src.fcalls+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Summoner")
			var/skillcount=0
			for(var/obj/skills/Mana_Blow/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Mana_Blow
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//thief
	if(src.class=="Thief")
		var/skillcount=0
		for(var/obj/skills/Steal/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Steal
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Thief")
			var/skillcount=0
			for(var/obj/skills/Hide/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Hide
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//dark mage
	if(src.class=="Dark Mage")
		var/skillcount=0
		for(var/obj/skills/Fire/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Fire
			X:loc=src
			src.spells+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Dark Mage")
			var/skillcount=0
			for(var/obj/skills/Ice_Shard/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Ice_Shard
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Dark Mage")
			var/skillcount=0
			for(var/obj/skills/Poison/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Poison
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=15)
		if(src.class=="Dark Mage")
			var/skillcount=0
			for(var/obj/skills/Stop/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Stop
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=20)
		if(src.class=="Dark Mage")
			var/skillcount=0
			for(var/obj/skills/Mana_Blow/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Mana_Blow
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//archer
	if(src.class=="Archer")
		var/skillcount=0
		for(var/obj/skills/Arrow_Flurry/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Arrow_Flurry
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Archer")
			var/skillcount=0
			for(var/obj/skills/Peirce/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Peirce
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Archer")
			var/skillcount=0
			for(var/obj/skills/Mana_Shot/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Mana_Shot
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//light mage
	if(src.class=="Light Mage")
		var/skillcount=0
		for(var/obj/skills/Res/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Res
			X:loc=src
			src.spells+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/Ray/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Ray
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/Rev/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Rev
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=15)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/Paralyze/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Paralyze
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=20)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/MeRes/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/MeRes
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=25)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/GiRes/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/GiRes
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=30)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/Mana_Blow/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Mana_Blow
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=50)
		if(src.class=="Light Mage")
			var/skillcount=0
			for(var/obj/skills/Full_Res/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Full_Res
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	//paladin
	if(src.class=="Paladin")
		var/skillcount=0
		for(var/obj/skills/Res/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Res
			X:loc=src
			src.spells+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Paladin")
			var/skillcount=0
			for(var/obj/skills/Slash/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Slash
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Paladin")
			var/skillcount=0
			for(var/obj/skills/Paralyze/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Paralyze
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=15)
		if(src.class=="Paladin")
			var/skillcount=0
			for(var/obj/skills/Taunt/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Taunt
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=20)
		if(src.class=="Paladin")
			var/skillcount=0
			for(var/obj/skills/Rev/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Rev
				X:loc=src
				src.spells+=X
				view(7,src) <<"[src] learned [X]!"
	//warrior
	if(src.class=="Warrior")
		var/skillcount=0
		for(var/obj/skills/Slash/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Slash
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Warrior")
			var/skillcount=0
			for(var/obj/skills/Taunt/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Taunt
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	if(src.level>=10)
		if(src.class=="Warrior")
			var/skillcount=0
			for(var/obj/skills/Twin_Slash/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Twin_Slash
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"
	//hero
	if(src.class=="Hero")
		var/skillcount=0
		for(var/obj/skills/Sacrifice/R in src.contents)
			skillcount+=1
		if(skillcount<=0)
			var/X=new/obj/skills/Sacrifice
			X:loc=src
			src.techs+=X
			view(7,src) <<"[src] learned [X]!"
	if(src.level>=5)
		if(src.class=="Hero")
			var/skillcount=0
			for(var/obj/skills/Taunt/R in src.contents)
				skillcount+=1
			if(skillcount<=0)
				var/X=new/obj/skills/Taunt
				X:loc=src
				src.techs+=X
				view(7,src) <<"[src] learned [X]!"

mob/verb/World_News()
	switch(alert("Read or Post?","World News","Read","Post","Edit"))
		if("Post")
			var/message=input(usr,"What would you like to add to the World News?","World News")as message
			message=copytext(message,1,500)
			if(message=="")
				usr<<"Sorry, you cant post a blank message."
				return
			message+="<br><b>Posted by: [usr] at [time2text(world.realtime,"hh:mm")] on [time2text(world.realtime,"MMM, DD, YYYY")]</b><br>"
			var/temp=worldmessage
			worldmessage=new/list()
			worldmessage+=message
			worldmessage+=temp
		if("Read")
			var/showmessages
			for(var/M in worldmessage)
				showmessages+="[M]"
				showmessages+="<HR WIDTH=100%><br></font>"
			usr<<browse({"
					<html><title>World News</title><body bgcolor="#191970" text="#D3D3D3">
					[showmessages]
					"},"window=World News;file=World News;display=1;clear=0;size=300x300;border=0;can_close=1;can_resize=1;can_minimize=1;titlebar=1")
		if("Edit")
			if(usr.GM>=4)
				var/edit=new/list()
				for(var/m in worldmessage)
					edit+=m
				var/which=input("Which post would you like to edit?","Edit Post")as null|anything in edit
				var/message=input(usr,"What would you like to add to the World News?","World News","[which]")as message
				message=copytext(message,1,500)
				if(message=="")
					worldmessage-=which
					usr<<"Post deleted"
					return
				message+="<br><b>Edited by: [usr] at [time2text(world.realtime,"hh:mm")] on [time2text(world.realtime,"MMM, DD, YYYY")]</b><br>"
				worldmessage+=message
				worldmessage-=which
			else
				usr<<"Only a GM may edit posts"
var/worldmessage=new/list()

turf
	loadgame
		icon='load game 1.dmi'
		layer=4
		density=1
		Click()
			if(usr!=null)
				if(usr.loading==0)
					usr.loading=1
					var/list/characters = usr.CharacterList()
					var/Cancel = " "
					var/list/menu = new()
					menu += characters
					menu += Cancel
					var/result = input("Load Character", "Firsthand Reality") in menu
					if(result==Cancel)
						alert("No Previously Saved Characters","Load Error")
						usr.loading=0
					else
						usr.client.load(result)
	newgame
		icon='new game 1.dmi'
		layer=4
		density=1
		Click()
			if(usr!=null)
				if(usr.loading==0)
					usr.loading=1
					usr.safe=1
					usr.oocon=0
					usr.loc=locate(7,20,2)
					usr.icon='malehuman.dmi'
					usr.race="Human"
					usr.sex="Male"
					usr.icon_state="invis"
					usr.class="Warrior"
					usr.client.screen+=new/obj/hud/battle/charcreate/person
					usr.client.screen+=new/obj/hud/battle/charcreate/hair
					alert(usr,"First you are going to Create an NPC Partner to join you in your travels","Please Note:")
					rename
					usr.name=input(usr,"What is your Partner's name?","Partner's Name","[usr.name]'s Partner")
					usr.name=copytext(usr.name,1,20)
					switch(alert(usr,"So their name is, [usr.name], correct?","Partner's Name","Yes","No"))
						if("No")
							goto rename
					usr.showstats()
					usr.addname()
//save/load stuff
mob/verb/Save(/**/)
	if(usr!=null)
		usr.overlays-=/obj/selectarrow
		if(usr.z==2||usr.z==8)
			usr.lastx=usr.partyleader:lastx
			usr.lasty=usr.partyleader:lasty
			usr.lastz=usr.partyleader:lastz
		else
			usr.lastx=usr.x
			usr.lasty=usr.y
			usr.lastz=usr.z
		var/templeader=usr.partyleader
		var/tempplayer2=usr.player2
		var/tempplayer3=usr.player3
		var/tempplayer4=usr.player4
		var/tempplayer5=usr.player5
		var/tempplayer6=usr.player6
		var/tempplayer7=usr.player7
		var/tempplayer8=usr.player8
		usr.partyleader=usr
		usr.player2=null
		usr.player3=null
		usr.player4=null
		usr.player5=null
		usr.player6=null
		usr.player7=null
		usr.player8=null
		var/tempplayer1pvp=usr.pvp1
		var/tempplayer2pvp=usr.pvp2
		var/tempplayer3pvp=usr.pvp3
		var/tempplayer4pvp=usr.pvp4
		var/tempplayer5pvp=usr.pvp5
		var/tempplayer6pvp=usr.pvp6
		var/tempplayer7pvp=usr.pvp7
		var/tempplayer8pvp=usr.pvp8
		usr.pvp1=null
		usr.pvp2=null
		usr.pvp3=null
		usr.pvp4=null
		usr.pvp5=null
		usr.pvp6=null
		usr.pvp7=null
		usr.pvp8=null
		usr<<"<b>Saving Game..."
		if(usr.partner==null)
			usr<<"<font color=red>Game could not be saved!!"
			return
		usr.client.save()
		usr.partyleader=templeader
		usr.player2=tempplayer2
		usr.player3=tempplayer3
		usr.player4=tempplayer4
		usr.player5=tempplayer5
		usr.player6=tempplayer6
		usr.player7=tempplayer7
		usr.player8=tempplayer8
		usr.pvp1=tempplayer1pvp
		usr.pvp2=tempplayer2pvp
		usr.pvp3=tempplayer3pvp
		usr.pvp4=tempplayer4pvp
		usr.pvp5=tempplayer5pvp
		usr.pvp6=tempplayer6pvp
		usr.pvp7=tempplayer7pvp
		usr.pvp8=tempplayer8pvp

client/proc/save()
	if(src!=null)
		var/firstletter=copytext(src.ckey, 1, 2)
		var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
		var/char_ckey = cKey(src.mob.name)
		F["/[ckey]/[char_ckey]"]<<src.mob
		src<<"<b>Save Complete!"
client/proc/load(char_ckey)
	var/firstletter=copytext(src.ckey, 1, 2)
	var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
	F["/[ckey]/[char_ckey]"]>>src.mob
	src<<"<b>Load Complete!"
mob/proc/CharacterList()
	var/firstletter=copytext(src.ckey, 1, 2)
	var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
	F.cd = "/[ckey]"
	var/list/characters = F.dir
	return characters


//character creation
obj
	charactercreation
		Start_Game
			layer=MOB_LAYER+12
			icon='startgame.bmp'

			density=1
			Click()
				if(usr.race=="Pantere")
					usr.sex="Female"
				if(usr.race=="Gauld")
					usr.sex="Male"
				if(usr.partner==null)
					switch(alert(usr,"Start game with this Partner?","Contine Creation","Yes","No"))
						if("Yes")
							usr.oocon=1
							usr.partner=new/mob/partner
							usr.partner=new/mob/partner
							usr.overlays+=new/obj/castenergy
							usr.partner:overlays=usr.overlays
							usr.partner:name=usr.name
							usr.partner:hairover=usr.hairover
							usr.partner:icon=usr.icon
							usr.partner:race=usr.race
							usr.partner:sex=usr.sex
							usr.partner:icon_state=""
							usr.partner:class=usr.class
							usr.partner:hp=usr.hp
							usr.partner:mhp=usr.mhp
							usr.partner:mp=usr.mp
							usr.partner:mmp=usr.mmp
							usr.partner:str=usr.str
							usr.partner:mstr=usr.mstr
							usr.partner:mgc=usr.mgc
							usr.partner:mmgc=usr.mmgc
							usr.partner:mgcdef=usr.mgcdef
							usr.partner:mmgcdef=usr.mmgcdef
							usr.partner:def=usr.def
							usr.partner:mdef=usr.mdef
							usr.partner:agi=usr.agi
							usr.partner:magi=usr.magi
							usr.partner:dex=usr.dex
							usr.partner:mdex=usr.mdex
							usr.partner:minhpup=usr.minhpup
							usr.partner:maxhpup=usr.maxhpup
							usr.partner:minmpup=usr.minmpup
							usr.partner:maxmpup=usr.maxmpup
							usr.partner:mindefup=usr.mindefup
							usr.partner:maxdefup=usr.maxdefup
							usr.partner:minstrup=usr.minstrup
							usr.partner:maxstrup=usr.maxstrup
							usr.partner:minmgcup=usr.minmgcup
							usr.partner:maxmgcup=usr.maxmgcup
							usr.partner:minmgcdefup=usr.minmgcdefup
							usr.partner:maxmgcdefup=usr.maxmgcdefup
							usr.partner:minagiup=usr.minagiup
							usr.partner:maxagiup=usr.maxagiup
							usr.partner:mindexup=usr.mindexup
							usr.partner:maxdexup=usr.maxdexup
							usr.overlays=new/list()
							usr.icon='malehuman.dmi'
							usr.race="Human"
							usr.sex="Male"
							usr.class="Warrior"
							usr.icon_state="invis"
							usr.hp=125
							usr.mhp=125
							usr.mp=25
							usr.mmp=25
							usr.str=10
							usr.mstr=10
							usr.mgc=10
							usr.mmgc=10
							usr.mgcdef=5
							usr.mmgcdef=5
							usr.def=5
							usr.mdef=5
							usr.agi=2
							usr.magi=2
							usr.dex=2
							usr.mdex=2
							usr.minhpup=10
							usr.maxhpup=15
							usr.minmpup=1
							usr.maxmpup=3
							usr.mindefup=2
							usr.maxdefup=7
							usr.minstrup=2
							usr.maxstrup=7
							usr.minmgcup=1
							usr.maxmgcup=3
							usr.minmgcdefup=1
							usr.maxmgcdefup=3
							usr.minagiup=2
							usr.maxagiup=7
							usr.mindexup=2
							usr.maxdexup=7
							usr.hairover=null
							usr.hair="invis"
							usr.charchanger()
							usr.loc=locate(7,85,2)
							alert(usr,"It is now time to create Yourself","Character Creation","OK")
							rename
							usr.name=input(usr,"What is thine name?","Character Name","[usr.key]")
							usr.name=copytext(usr.name,1,20)
							switch(alert(usr,"So your name is, [usr.name], correct?","Character Name","Yes","No"))
								if("No")
									goto rename
							usr.showstats()
							usr.addname()
							return
						if("No")
							return
				else
					switch(alert(usr,"Start game as this Character?","Start Game","Yes","No"))
						if("Yes")
							for(var/obj/hud/O in usr.client.screen)
								del O
							usr.autosave=1
							usr.song='world1.mid'
							sleep(1)
							usr.loc=locate(7,7,3)
							usr.icon_state=""
							usr.contents+=usr.partner
							world<<"<b><font color=white>[usr] the [usr.race] [usr.class] has joined!</font>"
							if(usr.music==1)
								usr<<sound('world1.mid',1)
							else
								usr<<sound(null)
							var/S=new/obj/equipment/armor/Shirt
							var/P=new/obj/equipment/pants/Pants
							S:loc=usr
							usr.inventory+=S
							P:loc=usr
							usr.inventory+=P
							var/W=new/obj/equipment/weapons/Sword
							if(usr.class=="Light Mage"||usr.class=="Dark Mage"||usr.class=="Necromancer"||usr.class=="Summoner")
								W=new/obj/equipment/weapons/Staff
							if(usr.class=="Archer")
								W=new/obj/equipment/weapons/Bow
							if(usr.class=="Monk")
								W=new/obj/equipment/weapons/Claws
							W:loc=usr
							usr.inventory+=W
							usr.overlays+=new/obj/castenergy
							if(usr.race=="Pantere")
								usr.sex="Female"
							if(usr.race=="Gauld")
								usr.sex="Male"
							usr.partner:owner=usr
							usr.savedplayer1=usr.partner
							alert(usr,"Side Note: To call your partner, or any other NPCs that may join you, Double Click on them from the Party Tab","Side Note")
							alert(usr,"Welcome to Firsthand Reality, We hope you enjoy your stay","Welcome, [usr.name]!")
							alert(usr,"To begin Firsthand Reality you will have to complete a short tutorial","Game Start")
							alert(usr,"To start it Talk to Kalm using the Talk Command","Tutorial")
		Base
			layer=MOB_LAYER+12
			icon='hpbase.bmp'

		Plus
			layer=MOB_LAYER+12
			icon='hud.dmi'
			icon_state="plus"
			pixel_y=8
		Minus
			layer=MOB_LAYER+12
			icon='hud.dmi'
			icon_state="minus"
			pixel_y=8
		minmax
			layer=MOB_LAYER+12
			icon='hud.dmi'
			icon_state="minus"
			pixel_y=(-8)
			pixel_x=(-12)
		Race
			layer=MOB_LAYER+12
			icon='race.bmp'

		Hero_Hair
			layer=MOB_LAYER+12
			icon='hairhero.dmi'
			icon_state="showing"
			Click()
				usr.hair="Hero"
				usr.overlays-=usr.hairover
				alert("This will set the color of your hair, all 0s will be black and all 255s will be white")
				var/hairred = input("How much red do you want to put into your hair?","Red","[usr.rhair]") as num
				var/hairgreen = input("How much green do you want to put into your hair?","Green","[usr.ghair]") as num
				var/hairblue = input("How much blue do you want to put into your hair?","Blue","[usr.bhair]") as num
				usr.hairover = 'hairhero.dmi'
				usr.hairover += rgb(hairred,hairgreen,hairblue)
				usr.rhair = hairred
				usr.ghair = hairgreen
				usr.bhair = hairblue
				usr.overlays+=usr.hairover
				usr.charchanger()
		Messy_Hair
			layer=MOB_LAYER+12
			icon='hairmessy.dmi'
			icon_state="showing"
			Click()
				usr.hair="Messy"
				usr.overlays-=usr.hairover
				alert("This will set the color of your hair, all 0s will be black and all 255s will be white")
				var/hairred = input("How much red do you want to put into your hair?","Red","[usr.rhair]") as num
				var/hairgreen = input("How much green do you want to put into your hair?","Green","[usr.ghair]") as num
				var/hairblue = input("How much blue do you want to put into your hair?","Blue","[usr.bhair]") as num
				usr.hairover = 'hairmessy.dmi'
				usr.hairover += rgb(hairred,hairgreen,hairblue)
				usr.rhair = hairred
				usr.ghair = hairgreen
				usr.bhair = hairblue
				usr.overlays+=usr.hairover
				usr.charchanger()
		Long_Hair
			layer=MOB_LAYER+12
			icon='hairlong.dmi'
			icon_state="showing"
			Click()
				usr.hair="Long"
				usr.overlays-=usr.hairover
				alert("This will set the color of your hair, all 0s will be black and all 255s will be white")
				var/hairred = input("How much Red dye?","Red","[usr.rhair]") as num
				var/hairgreen = input("How much Green dye?","Green","[usr.ghair]") as num
				var/hairblue = input("How much Blue dye?","Blue","[usr.bhair]") as num
				usr.hairover = 'hairlong.dmi'
				usr.hairover += rgb(hairred,hairgreen,hairblue)
				usr.rhair = hairred
				usr.ghair = hairgreen
				usr.bhair = hairblue
				usr.overlays+=usr.hairover
				usr.charchanger()
		Bald
			layer=MOB_LAYER+12
			icon='hairbase.dmi'
			icon_state="bald"
			Click()
				usr.hair="Bald"
				usr.overlays-=usr.hairover
				usr.charchanger()

		Human
			layer=MOB_LAYER+12
			icon='human.bmp'

			Click()
				usr.race="Human"
				if(usr.sex=="Male")
					usr.icon='malehuman.dmi'
					usr.overlays-=/obj/wings
					usr.overlays-=/obj/tail
				if(usr.sex=="Female")
					usr.icon='femalehuman.dmi'
				usr.charchanger()
				usr.mhp=125
				usr.hp=usr.mhp
				usr.mmp=25
				usr.mp=usr.mmp
				usr.mstr=10
				usr.str=usr.mstr
				usr.mmgc=10
				usr.mgc=usr.mmgc
				usr.mmgcdef=5
				usr.mgcdef=usr.mmgcdef
				usr.mdef=5
				usr.def=usr.mdef
				usr.magi=2
				usr.agi=usr.magi
				usr.mdex=2
				usr.dex=usr.mdex
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/humandescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Pantere
			icon='pantere.bmp'

			layer=MOB_LAYER+12
			Click()
				usr.overlays-=/obj/wings
				usr.overlays+=/obj/tail
				usr.race="Pantere"
				usr.icon='pantere.dmi'
				usr.charchanger()
				usr.mhp=95
				usr.hp=usr.mhp
				usr.mmp=20
				usr.mp=usr.mmp
				usr.mstr=10
				usr.str=usr.mstr
				usr.mmgc=10
				usr.mgc=usr.mmgc
				usr.mmgcdef=5
				usr.mgcdef=usr.mmgcdef
				usr.mdef=5
				usr.def=usr.mdef
				usr.magi=10
				usr.agi=usr.magi
				usr.mdex=10
				usr.dex=usr.mdex
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/panteredescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot

		Gauld
			layer=MOB_LAYER+12
			icon='gauld.bmp'

			Click()
				usr.overlays-=/obj/wings
				usr.overlays-=/obj/tail
				usr.race="Gauld"
				usr.icon='gauld.dmi'
				usr.charchanger()
				usr.mhp=150
				usr.hp=usr.mhp
				usr.mmp=0
				usr.mp=usr.mmp
				usr.mstr=25
				usr.str=usr.mstr
				usr.mmgc=0
				usr.mgc=usr.mmgc
				usr.mmgcdef=0
				usr.mgcdef=usr.mmgcdef
				usr.mdef=10
				usr.def=usr.mdef
				usr.magi=1
				usr.agi=usr.magi
				usr.mdex=1
				usr.dex=usr.mdex
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/gaulddescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Elf
			layer=MOB_LAYER+12
			icon='elf.bmp'

			Click()
				usr.race="Elf"
				if(usr.sex=="Male")
					usr.overlays-=/obj/wings
					usr.overlays-=/obj/tail
					usr.icon='maleelf.dmi'
				if(usr.sex=="Female")
					usr.icon='femaleelf.dmi'
				usr.charchanger()
				usr.mhp=80
				usr.hp=usr.mhp
				usr.mmp=50
				usr.mp=usr.mmp
				usr.mstr=5
				usr.str=usr.mstr
				usr.mmgc=25
				usr.mgc=usr.mmgc
				usr.mmgcdef=10
				usr.mgcdef=usr.mmgcdef
				usr.mdef=4
				usr.def=usr.mdef
				usr.magi=4
				usr.agi=usr.magi
				usr.mdex=4
				usr.dex=usr.mdex
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/elfdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Dark_Elf
			layer=MOB_LAYER+12
			icon='darkelf.bmp'

			Click()
				usr.race="Dark Elf"
				if(usr.sex=="Male")
					usr.overlays-=/obj/wings
					usr.overlays-=/obj/tail
					usr.icon='maledarkelf.dmi'
				if(usr.sex=="Female")
					usr.icon='femaledarkelf.dmi'
				usr.charchanger()
				usr.mhp=100
				usr.hp=usr.mhp
				usr.mmp=20
				usr.mp=usr.mmp
				usr.mstr=15
				usr.str=usr.mstr
				usr.mmgc=15
				usr.mgc=usr.mmgc
				usr.mmgcdef=5
				usr.mgcdef=usr.mmgcdef
				usr.mdef=5
				usr.def=usr.mdef
				usr.magi=2
				usr.agi=usr.magi
				usr.mdex=2
				usr.dex=usr.mdex
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/darkelfdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot

		Darkling
			layer=MOB_LAYER+12
			icon='darkling.bmp'

			Click()
				usr.race="Darkling"
				if(usr.sex=="Male")
					usr.overlays+=/obj/wings
					usr.overlays-=/obj/tail
					usr.icon='maledarkling.dmi'
				if(usr.sex=="Female")
					usr.icon='femaledarkling.dmi'
				usr.charchanger()
				usr.mhp=125
				usr.hp=usr.mhp
				usr.mmp=15
				usr.mp=usr.mmp
				usr.mstr=15
				usr.str=usr.mstr
				usr.mmgc=1
				usr.mgc=usr.mmgc
				usr.mmgcdef=5
				usr.mgcdef=usr.mmgcdef
				usr.mdef=5
				usr.def=usr.mdef
				usr.magi=5
				usr.agi=usr.magi
				usr.mdex=10
				usr.dex=usr.mdex
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/darklingdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot

		Male
			layer=MOB_LAYER+12
			icon='male.bmp'

			Click()
				usr.sex="Male"
				if(usr.race=="Human")
					usr.icon='malehuman.dmi'
				if(usr.race=="Elf")
					usr.icon='maleelf.dmi'
				if(usr.race=="Dark Elf")
					usr.icon='maledarkelf.dmi'
				if(usr.race=="Darkling")
					usr.overlays+=/obj/wings
					usr.icon='maledarkling.dmi'
				usr.charchanger()
		Female
			layer=MOB_LAYER+12
			icon='female.bmp'

			Click()
				usr.sex="Female"
				usr.overlays-=/obj/wings
				if(usr.race=="Human")
					usr.icon='femalehuman.dmi'
				if(usr.race=="Elf")
					usr.icon='femaleelf.dmi'
				if(usr.race=="Dark Elf")
					usr.icon='femaledarkelf.dmi'
				if(usr.race=="Darkling")
					usr.icon='femaledarkling.dmi'
				usr.charchanger()
		Class
			layer=MOB_LAYER+12
			icon='class.bmp'

		Warrior
			layer=MOB_LAYER+12
			icon='warrior.bmp'

			Click()
				usr.class="Warrior"
				usr.minhpup=10
				usr.maxhpup=15
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=2
				usr.maxagiup=6
				usr.mindexup=2
				usr.maxdexup=7
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/warriordescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Monk
			layer=MOB_LAYER+12
			icon='monk.bmp'

			Click()
				usr.class="Monk"
				usr.minhpup=10
				usr.maxhpup=15
				usr.minmpup=0
				usr.maxmpup=1
				usr.mindefup=5
				usr.maxdefup=10
				usr.minstrup=5
				usr.maxstrup=10
				usr.minmgcup=0
				usr.maxmgcup=1
				usr.minmgcdefup=2
				usr.maxmgcdefup=7
				usr.minagiup=2
				usr.maxagiup=6
				usr.mindexup=2
				usr.maxdexup=7
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/monkdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Hero
			layer=MOB_LAYER+12
			icon='hero.bmp'

			Click()
				usr.class="Hero"
				usr.minhpup=10
				usr.maxhpup=15
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=2
				usr.maxagiup=6
				usr.mindexup=2
				usr.maxdexup=7
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/herodescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Paladin
			layer=MOB_LAYER+12
			icon='paladin.bmp'

			Click()
				usr.class="Paladin"
				usr.minhpup=5
				usr.maxhpup=10
				usr.minmpup=2
				usr.maxmpup=7
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=2
				usr.maxmgcup=7
				usr.minmgcdefup=2
				usr.maxmgcdefup=7
				usr.minagiup=1
				usr.maxagiup=5
				usr.mindexup=1
				usr.maxdexup=5
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/paladindescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Light_Mage
			layer=MOB_LAYER+12
			icon='lightmage.bmp'

			Click()
				usr.class="Light Mage"
				usr.minhpup=2
				usr.maxhpup=7
				usr.minmpup=5
				usr.maxmpup=10
				usr.mindefup=1
				usr.maxdefup=5
				usr.minstrup=1
				usr.maxstrup=5
				usr.minmgcup=5
				usr.maxmgcup=10
				usr.minmgcdefup=2
				usr.maxmgcdefup=7
				usr.minagiup=1
				usr.maxagiup=5
				usr.mindexup=1
				usr.maxdexup=5
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/lightmagedescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Dark_Mage
			layer=MOB_LAYER+12
			icon='darkmage.bmp'

			Click()
				usr.class="Dark Mage"
				usr.minhpup=2
				usr.maxhpup=7
				usr.minmpup=5
				usr.maxmpup=10
				usr.mindefup=1
				usr.maxdefup=5
				usr.minstrup=1
				usr.maxstrup=5
				usr.minmgcup=5
				usr.maxmgcup=10
				usr.minmgcdefup=2
				usr.maxmgcdefup=7
				usr.minagiup=1
				usr.maxagiup=5
				usr.mindexup=1
				usr.maxdexup=5
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/darkmagedescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Summoner
			layer=MOB_LAYER+12
			icon='summoner.bmp'

			Click()
				usr.class="Summoner"
				usr.minhpup=2
				usr.maxhpup=7
				usr.minmpup=5
				usr.maxmpup=10
				usr.mindefup=1
				usr.maxdefup=5
				usr.minstrup=1
				usr.maxstrup=5
				usr.minmgcup=5
				usr.maxmgcup=10
				usr.minmgcdefup=2
				usr.maxmgcdefup=7
				usr.minagiup=1
				usr.maxagiup=5
				usr.mindexup=1
				usr.maxdexup=5
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/summonerdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Necromancer
			layer=MOB_LAYER+12
			icon='necromancer.bmp'

			Click()
				usr.class="Necromancer"
				usr.minhpup=5
				usr.maxhpup=10
				usr.minmpup=5
				usr.maxmpup=10
				usr.mindefup=1
				usr.maxdefup=5
				usr.minstrup=1
				usr.maxstrup=5
				usr.minmgcup=5
				usr.maxmgcup=10
				usr.minmgcdefup=2
				usr.maxmgcdefup=7
				usr.minagiup=1
				usr.maxagiup=5
				usr.mindexup=1
				usr.maxdexup=5
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/necromancerdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Tamer
			layer=MOB_LAYER+12
			icon='tamer.bmp'

			Click()
				usr.class="Tamer"
				usr.minhpup=10
				usr.maxhpup=15
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=2
				usr.maxagiup=6
				usr.mindexup=2
				usr.maxdexup=7
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/tamerdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Thief
			layer=MOB_LAYER+12
			icon='thief.bmp'

			Click()
				usr.class="Thief"
				usr.minhpup=5
				usr.maxhpup=10
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=5
				usr.maxagiup=10
				usr.mindexup=5
				usr.maxdexup=10
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/thiefdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Archer
			layer=MOB_LAYER+12
			icon='archer.bmp'

			Click()
				usr.class="Archer"
				usr.minhpup=5
				usr.maxhpup=10
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=5
				usr.maxagiup=10
				usr.mindexup=5
				usr.maxdexup=10
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/archerdescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Ninja
			layer=MOB_LAYER+12
			icon='ninja.bmp'

			Click()
				usr.class="Ninja"
				usr.minhpup=5
				usr.maxhpup=10
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=5
				usr.maxagiup=10
				usr.mindexup=5
				usr.maxdexup=10
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/ninjadescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot
		Samurai
			layer=MOB_LAYER+12
			icon='samurai.bmp'

			Click()
				usr.class="Samurai"
				usr.minhpup=10
				usr.maxhpup=15
				usr.minmpup=1
				usr.maxmpup=5
				usr.mindefup=2
				usr.maxdefup=7
				usr.minstrup=2
				usr.maxstrup=7
				usr.minmgcup=1
				usr.maxmgcup=5
				usr.minmgcdefup=1
				usr.maxmgcdefup=5
				usr.minagiup=2
				usr.maxagiup=6
				usr.mindexup=2
				usr.maxdexup=7
				usr.showstats()
				for(var/obj/hud/battle/descriptions/O in usr.client.screen)
					del O
				usr.iconx=-1
				usr.icony=0
				usr.hudx=5
				usr.hudypix=1
				addspot
				usr.iconx+=1
				usr.hudx+=1
				new/obj/hud/battle/descriptions/samuraidescription(usr.client)
				if(usr.hudypix>=5&&usr.hudx>=13)
					return
				else
					if(usr.hudx>=13)
						usr.icony+=1
						usr.iconx=-1
						usr.hudypix+=1
						usr.hudx=5
						goto addspot
					else
						if(usr.hudypix>=5&&usr.hudx>=13)
							return
						else
							goto addspot

mob/proc/showstats(/**/)
	if(usr!=null)
		for(var/obj/hud/battle/charactercreation/character/H in usr.client.screen)
			del H
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=8
		usr.hudypix=16
		var/copyspot=0
		var/num2show=num2text(usr.mhp)
		loop1
		copyspot+=1
		var/shownum=copytext(num2show,copyspot,copyspot+1)
		var/shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop1
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=7
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.mmp)
		loop2
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop2
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=6
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.str)
		loop3
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop3
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=5
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.def)
		loop4
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop4
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=4
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.mgc)
		loop5
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop5
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=3
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.mgcdef)
		loop6
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop6
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=2
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.dex)
		loop7
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop7
		usr.hudx=3
		usr.hudxpix=(-0)
		usr.hudy=1
		usr.hudypix=16
		copyspot=0
		num2show=num2text(usr.agi)
		loop8
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop8
		usr.showminstatgains()
		usr.showmaxstatgains()

mob/proc/showminstatgains()
	if(usr!=null)
		usr.hudx=4
		usr.hudxpix=(-0)
		usr.hudy=8
		usr.hudypix=0
		var/copyspot=0
		var/num2show=num2text(usr.minhpup)
		loop1
		copyspot+=1
		var/shownum=copytext(num2show,copyspot,copyspot+1)
		var/shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop1
		usr.hudx=4
		usr.hudxpix=(-0)
		usr.hudy=7
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.minmpup)
		loop2
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop2
		usr.hudx=4
		usr.hudxpix=(0)
		usr.hudy=6
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.minstrup)
		loop3
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop3
		usr.hudx=4
		usr.hudxpix=(0)
		usr.hudy=5
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.mindefup)
		loop4
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop4
		usr.hudx=4
		usr.hudxpix=(0)
		usr.hudy=4
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.minmgcup)
		loop5
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop5
		usr.hudx=4
		usr.hudxpix=(0)
		usr.hudy=3
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.minmgcdefup)
		loop6
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop6
		usr.hudx=4
		usr.hudxpix=(0)
		usr.hudy=2
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.mindexup)
		loop7
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop7
		usr.hudx=4
		usr.hudxpix=(0)
		usr.hudy=1
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.minagiup)
		loop8
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<31)
			goto loop8

mob/proc/showmaxstatgains()
	if(usr!=null)
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=8
		usr.hudypix=0
		var/copyspot=0
		var/num2show=num2text(usr.maxhpup)
		loop1
		copyspot+=1
		var/shownum=copytext(num2show,copyspot,copyspot+1)
		var/shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop1
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=7
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxmpup)
		loop2
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop2
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=6
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxstrup)
		loop3
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop3
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=5
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxdefup)
		loop4
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop4
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=4
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxmgcup)
		loop5
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop5
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=3
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxmgcdefup)
		loop6
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop6
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=2
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxdexup)
		loop7
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop7
		usr.hudx=4
		usr.hudxpix=(32)
		usr.hudy=1
		usr.hudypix=0
		copyspot=0
		num2show=num2text(usr.maxagiup)
		loop8
		copyspot+=1
		shownum=copytext(num2show,copyspot,copyspot+1)
		shownumber=new/obj/hud/battle/charactercreation/character(usr.client)
		shownumber:icon_state=shownum
		usr.hudxpix+=8
		if(usr.hudxpix<62)
			goto loop8

mob/proc/addname()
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


mob
	proc
		charchanger()
			for(var/obj/hud/battle/charcreate/person/P in src.client.screen)
				P.icon=src.icon
				P.icon_state=""
			for(var/obj/hud/battle/charcreate/hair/H in src.client.screen)
				H.icon='hairbase.dmi'
				H.icon_state=src.hair
				H.icon+=rgb(src.rhair,src.ghair,src.bhair)
