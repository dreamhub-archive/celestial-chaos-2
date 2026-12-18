obj/selectarrow
	icon='objs.dmi'
	icon_state="selectarrow"
obj/name
	icon='text.dmi'
	icon_state=""
	density=0
	layer=MOB_LAYER-1
obj/damagenum
	icon='damagenums.dmi'
	icon_state=""
	density=0
	layer=MOB_LAYER+10
obj/healnum
	icon='healnums.dmi'
	icon_state=""
	density=0
	layer=MOB_LAYER+10
obj/hud/battle
	charactercreation
		character
			icon='statnums.dmi'
			icon_state="0"
			layer=200
			New(client/C)
				screen_loc = "[usr.hudx]:[usr.hudxpix],[usr.hudy]:[usr.hudypix]"
				C.screen+=src
	character
		icon='alphabet.dmi'
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.hudx]:[usr.hudxpix],2:[usr.hudypix]"
	battlecharacter
		icon='alphabet.dmi'
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.hudx]:[usr.hudxpix],13:[usr.hudypix]"
	topmen/battlecharacter
		icon='alphabet.dmi'
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.hudx]:[usr.hudxpix],13:[usr.hudypix]"
	hpnumber
		icon='text.dmi'
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.mainx]:[usr.newx],[usr.mainy]:10"
			C.screen+=src
	descriptions
		humandescription
			layer=MOB_LAYER+111
			density=1
			icon='humandescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		elfdescription
			layer=MOB_LAYER+111
			density=1
			icon='elfdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		darkelfdescription
			layer=MOB_LAYER+111
			density=1
			icon='darkelfdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		darklingdescription
			layer=MOB_LAYER+111
			density=1
			icon='darklingdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		gaulddescription
			layer=MOB_LAYER+111
			density=1
			icon='gaulddescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		panteredescription
			layer=MOB_LAYER+111
			density=1
			icon='panteredescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		warriordescription
			layer=MOB_LAYER+111
			density=1
			icon='warriordescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		monkdescription
			layer=MOB_LAYER+111
			density=1
			icon='monkdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		herodescription
			layer=MOB_LAYER+111
			density=1
			icon='herodescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		paladindescription
			layer=MOB_LAYER+111
			density=1
			icon='paladindescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		lightmagedescription
			layer=MOB_LAYER+111
			density=1
			icon='lightmagedescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		darkmagedescription
			layer=MOB_LAYER+111
			density=1
			icon='darkmagedescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		summonerdescription
			layer=MOB_LAYER+111
			density=1
			icon='summonerdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		necromancerdescription
			layer=MOB_LAYER+111
			density=1
			icon='necromancerdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		tamerdescription
			layer=MOB_LAYER+111
			density=1
			icon='tamerdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		thiefdescription
			layer=MOB_LAYER+111
			density=1
			icon='thiefdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		archerdescription
			density=1
			icon='archerdescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		ninjadescription
			layer=MOB_LAYER+111
			density=1
			icon='ninjadescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		samuraidescription
			layer=MOB_LAYER+111
			density=1
			icon='samuraidescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
		mimedescription
			layer=MOB_LAYER+111
			density=1
			icon='mimedescription.bmp'
			New(client/C)
				src.icon_state="[usr.iconx],[usr.icony]"
				screen_loc = "[usr.hudx],[usr.hudypix]"
				C.screen+=src
	next
		//next button
		icon='hud.dmi'
		icon_state="next"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "13,1"
			C.screen+=src
		Click()
			for(var/obj/hud/battle/S in usr.client.screen)
				if(S!=src)
					del S
				else
					S.icon_state="invis"
			//storyline stuff
			if(usr.showtext=="King: Guards! Remove Them!~")
				usr.kingscene1()
				return
			if(usr.showtext=="King: According to you we're going to   need additional men~")
				usr.kingscene2()
				return
			if(usr.showtext=="King: It will lead you to the base of   the mountain.~")
				usr.kingscene3()
				return
			if(usr.showtext=="Guards?~")
				usr.y+=1
				sleep(10)
			if(usr.showtext=="Jordan: Have at them, my pets!~")
				usr.loc=locate(83,85,6)
				sleep(5)
				usr.loc=locate(83,86,6)
				sleep(5)
				usr.loc=locate(83,87,6)
				sleep(5)
				usr.dir=8
			if(usr.showtext=="Jordan: Mwa ha ha ha ha!!!~")
				usr.movable=1
				usr.battleset=1
				usr.partner:z=99
				var/mob/ag1=new/mob/Random/Aulderaun_Guard
				var/mob/ag2=new/mob/Random/Aulderaun_Guard
				var/mob/ag3=new/mob/Random/Aulderaun_Guard
				ag1.partyleader=usr
				ag2.partyleader=usr
				ag3.partyleader=usr
				ag1.party=1
				ag2.party=1
				ag3.party=1
				ag1.owner=usr
				ag2.owner=usr
				ag3.owner=usr
				usr.player2=ag1
				usr.player3=ag2
				usr.player4=ag3
				usr.party=1
				usr.setenemy1=null
				usr.setenemy2=new/mob/enemy/Fire_Dragon
				usr.setenemy3=new/mob/enemy/Jordan
				usr.setenemy4=new/mob/enemy/Fire_Dragon
				sleep(5)
				usr.battlestart()
			//normal stuff
			if(usr.showtext2!="~")
				usr.showtext=usr.showtext2
				usr.showtext2=usr.showtext3
				usr.showtext3=usr.showtext4
				usr.showtext4=usr.showtext5
				usr.showtext5=usr.showtext6
				usr.showtext6=usr.showtext7
				usr.showtext7=usr.showtext8
				usr.showtext8=usr.showtext9
				usr.showtext9="~"
				usr.talkbox()
				usr.showtext()
				return
			if(usr.showtext2=="~"&&usr.partyleader==usr)
				usr.movable=0
				usr.talking=0
			for(var/obj/S in usr.client.screen)
				del S
	mpnumber
		icon='text.dmi'
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.mainx]:[usr.newx],[usr.mainy]:2"
			C.screen+=src
	commands/attack
		icon='hud.dmi'
		icon_state="attack"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "1,2"
			C.screen+=src
		Click()
			if(usr.turn==1)
				usr<<sound('choose.wav')
				usr.targeting="attack"
				for(var/obj/hud/battle/topmen/H in usr.client.screen)
					del H
				usr.partyleader:showtext="Select target to attack~"
				usr.battletalkbox()
				usr.battleplayershowtext()
			else
				usr<<"It isnt your turn"
	commands/tech
		icon='hud.dmi'
		icon_state="tech"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "1,1"
			C.screen+=src
		Click()
			if(usr.turn==1)
				var/hasem=0
				for(var/obj/O in usr.techs)
					if(O.battleuseable=="Yes")
						hasem+=1
				if(hasem>0)
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="Select Technique to use~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('choose.wav')
				else
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="You dont have any Battle Type Techniques~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('no.wav')
			else
				usr<<"It isnt your turn"
	commands/magic
		icon='hud.dmi'
		icon_state="magic"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "1,2"
			C.screen+=src
		Click()
			if(usr.turn==1)
				var/hasem=0
				for(var/obj/O in usr.spells)
					if(O.battleuseable=="Yes")
						hasem+=1
				if(hasem>0)
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="Select Spell to Cast~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('choose.wav')
				else
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="You dont have any Battle Type Spells~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('no.wav')
			else
				usr<<"It isnt your turn"
	commands/defend
		icon='hud.dmi'
		icon_state="defend"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "1,1"
			C.screen+=src
		Click()
			if(usr.turn==1)
				for(var/obj/hud/battle/topmen/H in usr.client.screen)
					del H
				usr.commandremove()
				usr.targeting=null
				usr<<sound('choose.wav')
				usr.icon_state="defend"
				usr.gone=1
				usr.turn=0
				usr.overlays-=/obj/selectarrow
				if(usr.pvp==1)
					usr.pvpturncounter()
				else
					usr.turncounter()
			else
				usr<<"It isnt your turn"
	commands/forcecall
		icon='hud.dmi'
		icon_state="call"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "2,2"
			C.screen+=src
		Click()
			if(usr.turn==1)
				var/hasem=0
				for(var/obj/O in usr.fcalls)
					if(O.battleuseable=="Yes")
						hasem+=1
				if(hasem>0)
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="Select Spirit to Summon~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('choose.wav')
				else
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="You dont have any Battle Type Summons~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('no.wav')
			else
				usr<<"It isnt your turn"
	commands/item
		icon='hud.dmi'
		icon_state="item"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "2,2"
			C.screen+=src
		Click()
			if(usr.turn==1)
				var/hasem=0
				for(var/obj/O in usr.contents)
					if(O.battleuseable=="Yes")
						hasem+=1
				if(hasem>0)
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="Select Item to use~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('choose.wav')
				else
					for(var/obj/hud/battle/topmen/H in usr.client.screen)
						del H
					usr.partyleader:showtext="You dont have any Battle Type Items~"
					usr.battletalkbox()
					usr.battleplayershowtext()
					usr<<sound('no.wav')
			else
				usr<<"It isnt your turn"
	commands/escape
		icon='hud.dmi'
		icon_state="escape"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "2,1"
			C.screen+=src
		Click()
			if(usr.turn==1)
				if(usr.pvp==1)
					usr<<"You cant escape from this battle!"
					return
				var/bossesaround=0
				for(var/mob/M in oview(10,usr))
					if(M.chartype=="Boss")
						bossesaround+=1
				if(bossesaround<1)
					usr<<sound('choose.wav')
					usr.gone=1
					usr.turn=0
					usr.overlays-=/obj/selectarrow
					usr.commandremove()
					usr.targeting=null
					var/escape=rand(1,3)
					if(escape==2)
						usr<<"You failed to escape!"
						usr.turncounter()
						return
					else
						usr.playsound='escape.wav'
						usr.playsound()
						usr<<"You escaped!"
						usr.escape()
				else
					usr<<sound('no.wav')
					usr<<"You cant escape from bosses!"
			else
				usr<<"It isnt your turn"
	commands/row
		icon='hud.dmi'
		icon_state="row"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "2,1"
			C.screen+=src
		Click()
			if(usr.turn==1)
				usr<<sound('no.wav')
				usr<<"Still under construction"
			else
				usr<<"It isnt your turn"
	HP
		icon='hud.dmi'
		icon_state="HP"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.mainx],[usr.mainy]"
			C.screen+=src
	MP
		icon='hud.dmi'
		icon_state="MP"
		layer=MOB_LAYER+120
		New(client/C)
			screen_loc = "[usr.mainx],[usr.mainy]"
			C.screen+=src
	tl
		icon='hud.dmi'
		icon_state="tl"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "1,2"
			C.screen+=src
	rm
		icon='hud.dmi'
		icon_state="rm"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "13,2"
			C.screen+=src
	_
		icon='hud.dmi'
		icon_state=""
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "13,2"
			C.screen+=src
	lm
		icon='hud.dmi'
		icon_state="lm"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "1,2"
			C.screen+=src
	topmen/lall
		icon='hud.dmi'
		icon_state="lall"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "1,13"
			C.screen+=src
	tm
		icon='hud.dmi'
		icon_state="tm"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "[usr.newx],2"
			C.screen+=src
	topmen/mall
		icon='hud.dmi'
		icon_state="mall"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "[usr.newx],13"
			C.screen+=src
	tr
		icon='hud.dmi'
		icon_state="tr"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "13,2"
			C.screen+=src
	topmen/rall
		icon='hud.dmi'
		icon_state="rall"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "13,13"
			C.screen+=src
	bl
		icon='hud.dmi'
		icon_state="bl"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "1,1"
			C.screen+=src
	bm
		icon='hud.dmi'
		icon_state="bm"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "[usr.newx],1"
			C.screen+=src
	br
		icon='hud.dmi'
		icon_state="br"
		layer=MOB_LAYER+110
		New(client/C)
			screen_loc = "13,1"
			C.screen+=src
	charcreate/hair
		density=1
		icon='hairbase.dmi'
		icon_state=""
		New(client/C)
			src.icon_state="Bald"
			screen_loc = "7,7"
	charcreate/person
		density=1
		icon='malehuman.dmi'
		icon_state=""
		New(client/C)
			src.icon_state=""
			screen_loc = "7,7"

turf
	Entered()
		if(usr.safe==0)
			usr.steps-=1
			if(usr.steps<=0)
				if(usr.z!=2)
					usr.movable=1
					usr.battlestart()

mob/proc/battlestart(/**/)
	src.partyleader=src
	src.partyleader:stopped=0
	src.partyleader:paralyzed=0
	src.partyleader:enemies=0
	var/songtoplay='battlemusic.mid'
	if(usr.battleset==1)
		songtoplay='battlemusic2.mid'
	if(src.music==1)
		src<<sound(songtoplay,1)
	else
		src<<sound(null)
	if(src.partyleader:player2!=null)
		src.partyleader:player2:stopped=0
		src.partyleader:player2:paralyzed=0
		if(src.partyleader:player2:music==1)
			src.partyleader:player2<<sound(songtoplay,1)
	if(src.partyleader:player3!=null)
		src.partyleader:player3:stopped=0
		src.partyleader:player3:paralyzed=0
		if(src.partyleader:player3:music==1)
			src.partyleader:player3<<sound(songtoplay,1)
	if(src.partyleader:player4!=null)
		src.partyleader:player4:stopped=0
		src.partyleader:player4:paralyzed=0
		if(src.partyleader:player4:music==1)
			src.partyleader:player4<<sound(songtoplay,1)
	if(src.hp>0)
		src.icon_state="battle"
	else
		src.icon_state="dead"
	src.battlefield=null
	src.battlebg()
	src.battlelocator()
	src.battlefieldsetup()
	src.enemyplacer()
	if(src.pvp==1)
		src.pvpturncounter()
	else
		src.turncounter()



mob/proc/battlebg(/**/)
	usr=src
	new/obj/hud/battle/tl(src.client)
	src.newx=2
	loop1
	new/obj/hud/battle/tm(src.client)
	new/obj/hud/battle/bm(src.client)
	src.newx+=1
	if(src.newx<13)
		goto loop1
	new/obj/hud/battle/tr(src.client)
	new/obj/hud/battle/bl(src.client)
	new/obj/hud/battle/br(src.client)

mob/proc/battlehpshow(/**/)
	if(usr==null||src==null)
		return
	usr=src
	if(usr==null)
		return
	if(src.key&&src!=null)
		for(var/obj/hud/battle/hpnumber/H in usr.client.screen)
			del H
		for(var/obj/hud/battle/mpnumber/M in usr.client.screen)
			del M
		src.mainx=5
		src.mainy=2
		new/obj/hud/battle/HP(src.client)
		new/obj/hud/battle/MP(src.client)
		src.newx=12
		var/copyspot=0
		var/hpnumy=num2text(src.partyleader:hp)
		var/mpnumy=num2text(src.partyleader:mp)
		loop1
		copyspot+=1
		var/hpnum=copytext(hpnumy,copyspot,copyspot+1)
		var/mpnum=copytext(mpnumy,copyspot,copyspot+1)
		var/hpnumber=new/obj/hud/battle/hpnumber(src.client)
		hpnumber:icon_state=hpnum
		var/mpnumber=new/obj/hud/battle/mpnumber(src.client)
		mpnumber:icon_state=mpnum
		src.newx+=6
		if(src.newx<31)
			goto loop1
	if(src.partyleader:player2!=null)
		if(src.partyleader:player2!=null)
			src.mainx=5
			src.mainy=1
			new/obj/hud/battle/HP(src.client)
			new/obj/hud/battle/MP(src.client)
			src.newx=12
			var/copyspot2=0
			var/hpnumy2=num2text(src.partyleader:player2:hp)
			var/mpnumy2=num2text(src.partyleader:player2:mp)
			loop2
			copyspot2+=1
			var/hpnum2=copytext(hpnumy2,copyspot2,copyspot2+1)
			var/mpnum2=copytext(mpnumy2,copyspot2,copyspot2+1)
			var/hpnumber2=new/obj/hud/battle/hpnumber(src.client)
			hpnumber2:icon_state=hpnum2
			var/mpnumber2=new/obj/hud/battle/mpnumber(src.client)
			mpnumber2:icon_state=mpnum2
			src.newx+=6
			if(src.newx<31)
				goto loop2
	if(src.partyleader:player3!=null)
		if(src.partyleader:player3!=null)
			src.mainx=8
			src.mainy=2
			new/obj/hud/battle/HP(src.client)
			new/obj/hud/battle/MP(src.client)
			src.newx=12
			var/copyspot3=0
			var/hpnumy3=num2text(src.partyleader:player3:hp)
			var/mpnumy3=num2text(src.partyleader:player3:mp)
			loop3
			copyspot3+=1
			var/hpnum3=copytext(hpnumy3,copyspot3,copyspot3+1)
			var/mpnum3=copytext(mpnumy3,copyspot3,copyspot3+1)
			var/hpnumber3=new/obj/hud/battle/hpnumber(src.client)
			hpnumber3:icon_state=hpnum3
			var/mpnumber3=new/obj/hud/battle/mpnumber(src.client)
			mpnumber3:icon_state=mpnum3
			src.newx+=6
			if(src.newx<31)
				goto loop3
	if(src.partyleader:player4!=null)
		if(src.partyleader:player4!=null)
			src.mainx=8
			src.mainy=1
			new/obj/hud/battle/HP(src.client)
			new/obj/hud/battle/MP(src.client)
			src.newx=12
			var/copyspot4=0
			var/hpnumy4=num2text(src.partyleader:player4:hp)
			var/mpnumy4=num2text(src.partyleader:player4:mp)
			loop4
			copyspot4+=1
			var/hpnum4=copytext(hpnumy4,copyspot4,copyspot4+1)
			var/mpnum4=copytext(mpnumy4,copyspot4,copyspot4+1)
			var/hpnumber4=new/obj/hud/battle/hpnumber(src.client)
			hpnumber4:icon_state=hpnum4
			var/mpnumber4=new/obj/hud/battle/mpnumber(src.client)
			mpnumber4:icon_state=mpnum4
			src.newx+=6
			if(src.newx<31)
				goto loop4


mob/proc/escape(/**/)
	usr.partyleader:battlefield=null
	if(usr.partyleader:lastz==4)
		usr.partyleader:steps=rand(5,10)
	else
		usr.partyleader:steps=rand(15,20)
	usr.partyleader:client:eye=usr.partyleader
	usr.partyleader:loc=locate(usr.partyleader:lastx,usr.partyleader:lasty,usr.partyleader:lastz)
	usr.partyleader:movable=0
	usr.partyleader:enemies=0
	usr.partyleader:maxenemies=0
	usr.partyleader:icon_state=""
	usr.partyleader:hudremove()
	if(usr.partyleader:music==1)
		usr.partyleader<<sound(usr.partyleader:song,1)
	if(usr.partyleader:player2!=null)
		usr.partyleader:player2:loc=usr.partyleader:loc
		if(usr.partyleader:player2:key)
			usr.partyleader:player2:client:eye=usr.partyleader:player2
			usr.partyleader:player2:hudremove()
		usr.partyleader:player2:icon_state=""
		if(usr.partyleader:player2:music==1)
			usr.partyleader:player2<<sound(usr.partyleader:player2:song,1)
	if(usr.partyleader:player3!=null)
		usr.partyleader:player3:loc=usr.partyleader:loc
		if(usr.partyleader:player3:key)
			usr.partyleader:player3:client:eye=usr.partyleader:player3
			usr.partyleader:player3:hudremove()
		usr.partyleader:player3:icon_state=""
		if(usr.partyleader:player3:music==1)
			usr.partyleader:player3<<sound(usr.partyleader:player3:song,1)
	if(usr.partyleader:player4!=null)
		usr.partyleader:player4:loc=usr.partyleader:loc
		if(usr.partyleader:player4:key)
			usr.partyleader:player4:client:eye=usr.partyleader:player4
			usr.partyleader:player4:hudremove()
		usr.partyleader:player4:icon_state=""
		if(usr.partyleader:player4:music==1)
			usr.partyleader:player4<<sound(usr.partyleader:player4:song,1)
	if(usr.partyleader:player5!=null)
		del(usr.partyleader:player5)
	if(usr.partyleader:player6!=null)
		del(usr.partyleader:player6)
	if(usr.partyleader:player7!=null)
		del(usr.partyleader:player7)
	if(usr.partyleader:player8!=null)
		del(usr.partyleader:player8)
	return

mob/proc/battlelocator(/**/)
	src.lastx=src.x
	src.lasty=src.y
	src.lastz=src.z
	var/battlefields=new/list()
	var/bfadd=0
	spotty
	bfadd+=1
	battlefields+=bfadd
	if(bfadd<=48)
		goto spotty
	for(var/mob/M in world)
		if(M.battlefield in battlefields)
			battlefields-=M.battlefield
	var/selector=0
	select
	selector+=1
	if(selector in battlefields)
		usr.battlefield=selector
	else
		if(selector<=50)
			goto select
		else
			world<<"It appears that all the battle fields have become full!"
			return
	var/xspot=10
	var/yspot=0
	if(usr.battlefield>=1&&usr.battlefield<=6)
		xspot+=(usr.battlefield*14)
		yspot=5
	if(usr.battlefield>=7&&usr.battlefield<=12)
		xspot-=84
		xspot+=(usr.battlefield*14)
		yspot=17
	if(usr.battlefield>=13&&usr.battlefield<=18)
		xspot-=168
		xspot+=(usr.battlefield*14)
		yspot=29
	if(usr.battlefield>=19&&usr.battlefield<=24)
		xspot-=252
		xspot+=(usr.battlefield*14)
		yspot=41
	if(usr.battlefield>=25&&usr.battlefield<=30)
		xspot-=336
		xspot+=(usr.battlefield*14)
		yspot=53
	if(usr.battlefield>=31&&usr.battlefield<=36)
		xspot-=420
		xspot+=(usr.battlefield*14)
		yspot=65
	if(usr.battlefield>=37&&usr.battlefield<=42)
		xspot-=504
		xspot+=(usr.battlefield*14)
		yspot=77
	if(usr.battlefield>=43&&usr.battlefield<=48)
		xspot-=588
		xspot+=(usr.battlefield*14)
		yspot=89
	src.loc=locate(xspot,yspot,2)
	src.client.eye=locate(src.x-3,src.y,src.z)
	if(src.player2!=null)
		src.player2:loc=locate(src.x,src.y-1,src.z)
		if(src.player2:key)
			src.player2:client:eye=locate(src.x-3,src.y,src.z)
			src.player2:battlebg()
		if(src.player2:hp>0)
			src.player2:icon_state="battle"
		else
			src.player2:icon_state="dead"
	if(src.player3!=null)
		src.player3:loc=locate(src.x,src.y-2,src.z)
		if(src.player3:key)
			src.player3:client:eye=locate(src.x-3,src.y,src.z)
			src.player3:battlebg()
		if(src.player3:hp>0)
			src.player3:icon_state="battle"
		else
			src.player3:icon_state="dead"
	if(src.player4!=null)
		src.player4:loc=locate(src.x,src.y-3,src.z)
		if(src.player4:key)
			src.player4:client:eye=locate(src.x-3,src.y,src.z)
			src.player4:battlebg()
		if(src.player4:hp>0)
			src.player4:icon_state="battle"
		else
			src.player4:icon_state="dead"

mob/proc/battlefieldsetup(/**/)
	if(src.monsterleveltype=="Mysterious Tower")
		for(var/turf/T in view(100))
			if(T.name=="grass")
				T.icon_state="m"
			if(T.name=="sky")
				T.icon='tower.bmp'
		return
	if(src.monsterleveltype=="Arctica")
		for(var/turf/T in view(100))
			if(T.name=="grass")
				T.icon_state="snow"
			if(T.name=="sky")
				T.icon='clouds.bmp'
		return
	if(src.monsterleveltype=="Desert")
		for(var/turf/T in view(100))
			if(T.name=="grass")
				T.icon_state="m"
			if(T.name=="sky")
				T.icon='clouds.bmp'
		return
	if(src.lastz==5)
		for(var/turf/T in view(100))
			if(T.name=="grass")
				T.icon_state="m"
			if(T.name=="sky")
				T.icon='blackbg.bmp'
		return
	else
		for(var/turf/T in view(100))
			if(T.name=="grass")
				T.icon_state="grass"
			if(T.name=="sky")
				T.icon='clouds.bmp'
		return

mob/proc/playsound(/**/)
	if(src.partyleader!=null)
		if(src.partyleader:music==1)
			src.partyleader<<sound(src.playsound)
	if(src.partyleader:player2!=null)
		if(src.partyleader:player2:music==1)
			src.partyleader:player2<<sound(src.playsound)
	if(src.partyleader:player3!=null)
		if(src.partyleader:player3:music==1)
			src.partyleader:player3<<sound(src.playsound)
	if(src.partyleader:player4!=null)
		if(src.partyleader:player4:music==1)
			src.partyleader:player4<<sound(src.playsound)

mob/proc/commandremove()
	for(var/obj/hud/battle/commands/S in src.client.screen)
		S.icon_state="invis"
mob/proc/hudremove()
	for(var/obj/hud/battle/S in src.client.screen)
		del S


mob
	proc
		turnstarter(/**/)
			if(src:gone==0)
				if(src.paralyzed<=0&&src.stopped<=0)
					if(src:hp>0)
						if(src.poisoned==1)
							usr.damageshow=round(src.mhp/rand(10,20))
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							src.damageshow()
							src.hp-=usr.damageshow
							flick("damage",src)
							if(src.hp<0)
								src.hp=1
						if(src.poisoned==-1)
							usr.healshow=round(src.mhp/rand(10,20))
							if(usr.healshow<=0)
								usr.healshow=1
							if(usr.healshow>9999)
								usr.healshow=9999
							src.healshow()
							src.hp+=usr.healshow
							if(src.hp>src.mhp)
								src.hp=src.mhp
						if(src.key)
							if(src.npccontrol==0)
								src<<sound('turn.wav')
								src:gone=1
								src.hiding-=1
								new/obj/hud/battle/commands/attack(src:client)
								new/obj/hud/battle/commands/tech(src:client)
								new/obj/hud/battle/commands/magic(src:client)
								new/obj/hud/battle/commands/item(src:client)
								new/obj/hud/battle/commands/defend(src:client)
								new/obj/hud/battle/commands/escape(src:client)
								new/obj/hud/battle/commands/forcecall(src:client)
								new/obj/hud/battle/commands/row(src:client)
								src:icon_state="battle"
								src:turn=1
								src:overlays+=new/obj/selectarrow
								return
							else
								src:icon_state="battle"
								src:turn=1
								src:overlays+=new/obj/selectarrow
								src.teamatetargetselect()
								return
						else
							src:icon_state="battle"
							src:turn=1
							src:overlays+=new/obj/selectarrow
							var/skillcounter=0
							for(var/obj/skills/O in src)
								skillcounter+=1
							if(skillcounter>=1)
								switch(alert(src.partyleader,"Select Action","[src]'s Turn","Attack","Use Skill"))
									if("Attack")
										src.teamatetargetselect()
									if("Use Skill")
										src.teamateskillselect()
								return
							else
								src.teamatetargetselect()
							return
				else
					src.gone=1
					src.paralyzed-=1
					src.stopped-=1
					if(src.pvp==1)
						src.pvpturncounter()
					else
						src.turncounter()

mob/proc/turncounter(/**/)
	if(usr==null)
		return
	if(usr.chartype=="Monster"||usr.chartype=="Boss")
		usr=usr.attacker
	if(usr.partyleader!=null)
		usr=usr.partyleader
	if(usr.partyleader==null)
		return
	if(usr.key)
		usr.battlehpshow()
	if(usr.player2!=null)
		if(usr.player2:key)
			usr.player2:battlehpshow()
	if(usr.player3!=null)
		if(usr.player3:key)
			usr.player3:battlehpshow()
	if(usr.player4!=null)
		if(usr.player4:key)
			usr.player4:battlehpshow()
	sleep(1)
	if(usr.partyleader)
		if(usr!=null)
			if(usr:gone==0)
				if(usr:hp>0)
					usr.turnstarter()
					return
		if(usr.player2!=null)
			if(usr.player2:gone==0)
				if(usr.player2:hp>0)
					usr.player2:turnstarter()
					return
		if(usr.player3!=null)
			if(usr.player3:gone==0)
				if(usr.player3:hp>0)
					usr.player3:turnstarter()
					return
		if(usr.player4!=null)
			if(usr.player4:gone==0)
				if(usr.player4:hp>0)
					usr.player4:turnstarter()
					return
		if(usr.player5!=null)
			if(usr.player5:gone==0)
				if(usr.player5:hp>0)
					usr.player5:enemytargetselect()
					return
		if(usr.player6!=null)
			if(usr.player6:gone==0)
				if(usr.player6:hp>0)
					usr.player6:enemytargetselect()
					return
		if(usr.player7!=null)
			if(usr.player7:gone==0)
				if(usr.player7:hp>0)
					usr.player7:enemytargetselect()
					return
		if(usr.player8!=null)
			if(usr.player8:gone==0)
				if(usr.player8:hp>0)
					usr.player8:enemytargetselect()
					return
		usr:gone=0
		if(usr.player2!=null)
			usr.player2:gone=0
		if(usr.player3!=null)
			usr.player3:gone=0
		if(usr.player4!=null)
			usr.player4:gone=0
		if(usr.player5!=null)
			usr.player5:gone=0
		if(usr.player6!=null)
			usr.player6:gone=0
		if(usr.player7!=null)
			usr.player7:gone=0
		if(usr.player8!=null)
			usr.player8:gone=0
		if(usr.pvp==1)
			spawn(0)
				usr.pvpturncounter()
		else
			spawn(0)
				usr.turncounter()

mob/proc/enemyplacer(/**/)
	usr.player5=null
	usr.player6=null
	usr.player7=null
	usr.player8=null
	var/newenemy=rand(1,3)
	if(newenemy==1||usr.battleset==1)
		if(usr.battleset!=1)
			usr.enemyselect()
		var/mob/O=usr.newenemy
		if(usr.battleset==1)
			O=usr.setenemy1
		if(O!=null)
			O.loc=locate(usr.x-6,usr.y,usr.z)
			O.battlefield=usr.battlefield
			usr.player5=O
			O.attacker=usr
			usr.enemies+=1
			usr.maxenemies+=1
	if(usr.battleset!=1)
		usr.enemyselect()
	var/mob/X=usr.newenemy
	if(usr.battleset==1)
		X=usr.setenemy2
	if(X!=null)
		X.loc=locate(usr.x-6,usr.y-1,usr.z)
		X.battlefield=usr.battlefield
		usr.player6=X
		X.attacker=usr
		usr.enemies+=1
		usr.maxenemies+=1
	newenemy=rand(1,3)
	if(newenemy==1||usr.battleset==1)
		if(usr.battleset!=1)
			usr.enemyselect()
		var/mob/P=usr.newenemy
		if(usr.battleset==1)
			P=usr.setenemy3
		if(P!=null)
			P.loc=locate(usr.x-6,usr.y-2,usr.z)
			P.battlefield=usr.battlefield
			usr.player7=P
			P.attacker=usr
			usr.enemies+=1
			usr.maxenemies+=1
	newenemy=rand(1,3)
	if(newenemy==1||usr.battleset==1)
		if(usr.battleset!=1)
			usr.enemyselect()
		var/mob/Q=usr.newenemy
		if(usr.battleset==1)
			Q=usr.setenemy4
		if(Q!=null)
			Q.loc=locate(usr.x-6,usr.y-3,usr.z)
			Q.battlefield=usr.battlefield
			usr.player8=Q
			Q.attacker=usr
			usr.enemies+=1
			usr.maxenemies+=1
	usr.expg=0
	usr.goldg=0
	if(usr.player6!=null)
		usr.expg+=usr.player6:exp
		usr.goldg+=usr.player6:gold
	if(usr.player5!=null)
		usr.expg+=usr.player5:exp
		usr.goldg+=usr.player5:gold
	if(usr.player7!=null)
		usr.expg+=usr.player7:exp
		usr.goldg+=usr.player7:gold
	if(usr.player8!=null)
		usr.expg+=usr.player8:exp
		usr.goldg+=usr.player8:gold
	var/divider=1
	if(usr.player2!=null)
		divider+=(1/2)
	if(usr.player3!=null)
		divider+=(1/2)
	if(usr.player4!=null)
		divider+=(1/2)
	usr.goldg=round(usr.goldg/divider)
	usr.expg=round(usr.expg/divider)
	usr.battleset=0

mob/proc/damageshow(/**/)
	var/P=src.loc
	var/damage=usr.damageshow
	if(damage=="Miss")
		goto miss
	damage=num2text(damage)
	var/pxplus=-7
	var/spot=0
	here
	spot+=1
	pxplus+=7
	var/obj/O=new/obj/damagenum
	O.pixel_x+=pxplus
	O.loc=src.loc
	flick("[copytext(damage,spot,spot+1)]",O)
	if(pxplus<21)
		goto here
	miss
	if(damage=="Miss")
		usr.playsound='miss.wav'
		usr.playsound()
		var/obj/X=new/obj/damagenum
		X.loc=src.loc
		var/dodge=rand(1,3)
		if(dodge==2)
			flick("dodge",X)
		else
			flick("Miss",X)
	spawn(10)
	for(var/obj/D in P)
		if(D.name=="damagenum")
			del D

mob/proc/healshow(/**/)
	var/P=src.loc
	var/healing=usr.healshow
	healing=num2text(healing)
	var/pxplus=-7
	var/spot=0
	here
	spot+=1
	pxplus+=7
	var/obj/O=new/obj/healnum
	O.pixel_x+=pxplus
	O.loc=src.loc
	flick("[copytext(healing,spot,spot+1)]",O)
	if(pxplus<21)
		goto here
	spawn(10)
	for(var/obj/D in P)
		if(D.name=="healnum")
			del D

mob/proc/enemyselect(/**/)
	var/maxlevel=usr.maxmonsterlevel
	var/minlevel=usr.minmonsterlevel
	var/newenemy=rand(minlevel,maxlevel)
	if(usr.monsterleveltype=="Newbie")
		if(newenemy==5)
			usr.newenemy=new/mob/enemy/Dragon
			return
		else
			usr.newenemy=new/mob/enemy/Slime
			return
	if(usr.monsterleveltype=="cave1")
		if(newenemy==1||newenemy==2||newenemy==3)
			usr.newenemy=new/mob/enemy/Bat
			return
		else
			usr.newenemy=new/mob/enemy/Rock_Golem
			return
	if(usr.monsterleveltype=="dregauld")
		if(newenemy==1||newenemy==2)
			usr.newenemy=new/mob/enemy/Fire_Dragon
			return
		if(newenemy==3)
			usr.newenemy=new/mob/enemy/Dragon
			return
		else
			usr.newenemy=new/mob/enemy/Ice_Dragon
			return
	if(usr.monsterleveltype=="dregar")
		if(newenemy==1)
			usr.newenemy=new/mob/enemy/Ice_Dragon
			return
		if(newenemy==2||newenemy==3)
			usr.newenemy=new/mob/enemy/Dragon_Lord
			return
		else
			usr.newenemy=new/mob/enemy/Fire_Dragon
			return
	if(usr.monsterleveltype=="aulderaun")
		if(newenemy==2||newenemy==3)
			usr.newenemy=new/mob/enemy/Dragon_Lord
			return
		if(newenemy==1)
			usr.newenemy=new/mob/enemy/Chimera
			return
		else
			usr.newenemy=new/mob/enemy/Skeleton_Warrior
			return
	if(usr.monsterleveltype=="Zydoc")
		if(newenemy==2||newenemy==3)
			usr.newenemy=new/mob/enemy/Mech_Knight
			return
		else
			usr.newenemy=new/mob/enemy/Harpy
			return
	if(usr.monsterleveltype=="Xelion")
		if(newenemy==2||newenemy==3||newenemy==5)
			usr.newenemy=new/mob/enemy/Farx
			return
		else
			usr.newenemy=new/mob/enemy/Forest_Bat
			return
	if(usr.monsterleveltype=="Emnet")
		if(newenemy==2||newenemy==3||newenemy==5)
			usr.newenemy=new/mob/enemy/Marauder
			return
		else
			usr.newenemy=new/mob/enemy/Marauder
			return
	if(usr.monsterleveltype=="Desert")
		if(newenemy==2||newenemy==3||newenemy==5)
			usr.newenemy=new/mob/enemy/Desert_Rat
			return
		else
			usr.newenemy=new/mob/enemy/Desert_Rat
			return
	if(usr.monsterleveltype=="Arctica")
		if(newenemy==2||newenemy==3||newenemy==5)
			usr.newenemy=new/mob/enemy/Snow_Rabbit
			return
		else
			usr.newenemy=new/mob/enemy/Snow_Rabbit
			return
	if(usr.monsterleveltype=="Mysterious Tower")
		if(newenemy==2||newenemy==3||newenemy==5)
			usr.newenemy=new/mob/enemy/Ghost
			return
		else
			usr.newenemy=new/mob/enemy/Ghost
			return
	else
		usr.newenemy=new/mob/enemy/Slime
		return


/*
mob/proc/enemyselect(/**/)
	var/divider=1
	var/maxlevel=usr.level
	if(usr.player2!=null)
		maxlevel+=usr.player2:level
		divider+=1
	if(usr.player3!=null)
		maxlevel+=usr.player3:level
		divider+=1
	if(usr.player4!=null)
		maxlevel+=usr.player4:level
		divider+=1
	maxlevel=round(maxlevel/divider)
	if(maxlevel>13)
		maxlevel=13
	var/minlevel=(maxlevel-5)
	if(minlevel<1)
		minlevel=1
	var/newenemy=rand(minlevel,maxlevel)
	if(newenemy==13)
		usr.newenemy=new/mob/enemy/Wraith_of_Death
		return
	if(newenemy==12)
		usr.newenemy=new/mob/enemy/Mech_Knight
		return
	if(newenemy==11)
		usr.newenemy=new/mob/enemy/Harpy
		return
	if(newenemy==10)
		usr.newenemy=new/mob/enemy/Dragon_Lord
		return
	if(newenemy==9)
		usr.newenemy=new/mob/enemy/Rock_Golem
		return
	if(newenemy==8)
		usr.newenemy=new/mob/enemy/Chimera
		return
	if(newenemy==7)
		usr.newenemy=new/mob/enemy/Death
		return
	if(newenemy==6)
		usr.newenemy=new/mob/enemy/Fire_Dragon
		return
	if(newenemy==5)
		usr.newenemy=new/mob/enemy/Gargoyle
		return
	if(newenemy==4)
		usr.newenemy=new/mob/enemy/Ice_Dragon
		return
	if(newenemy==3)
		usr.newenemy=new/mob/enemy/Skeleton_Warrior
		return
	if(newenemy==2)
		usr.newenemy=new/mob/enemy/Dragon
		return
	if(newenemy==1)
		usr.newenemy=new/mob/enemy/Slime
		return
	else
		usr.newenemy=new/mob/enemy/Slime
		return
*/


mob/proc/enemynumber()
	var/newenemy=rand(1,2)
	if(newenemy==1)
		usr.enemyplacer()
	else
		usr.enemyplacer()

mob/proc/levelcheck(/**/)
	if(src.exp>=src.nexp)
		var/hpup=rand(src.minhpup,src.maxhpup)
		var/mpup=rand(src.minmpup,src.maxmpup)
		var/defup=rand(src.mindefup,src.maxdefup)
		var/strup=rand(src.minstrup,src.maxstrup)
		var/dexup=rand(src.mindexup,src.maxdexup)
		var/agiup=rand(src.minagiup,src.maxagiup)
		var/mgcup=rand(src.minmgcup,src.maxmgcup)
		var/mgcdefup=rand(src.minmgcdefup,src.maxmgcdefup)
		src.mhp+=hpup
		src.hp+=hpup
		src.mmp+=mpup
		src.mp+=mpup
		src.def+=defup
		src.str+=strup
		src.dex+=dexup
		src.agi+=agiup
		src.mgc+=mgcup
		src.mgcdef+=mgcdefup
		src.mdef+=defup
		src.mstr+=strup
		src.mdex+=dexup
		src.magi+=agiup
		src.mmgc+=mgcup
		src.mmgcdef+=mgcdefup
		var/maybe=rand(1,20)
		var/maxup=1
		if(maybe==10)
			maxup=2
		src.minhpup+=1
		src.maxhpup+=maxup
		src.cp+=11
		/*
		src.minmpup+=1
		src.maxmpup+=maxup
		src.minstrup+=1
		src.maxstrup+=maxup
		src.mindefup+=1
		src.maxdefup+=maxup
		src.minagiup+=1
		src.maxagiup+=maxup
		src.mindexup+=1
		src.maxdexup+=maxup
		src.minmgcup+=1
		src.maxmgcup+=maxup
		src.minmgcdefup+=1
		src.maxmgcdefup+=maxup
		*/
		src.level+=1
		view(src)<<"[src] has reached level [src.level]!"
		src.nexp+=(100+(501*src.level)+rand(-5,10))
		if(!src.key)
			src.baseskillcheck()
		spawn(0)
			src.levelcheck()
mob
	proc
		enemytargetselect(/**/)
			if(src:gone==0)
				if(src.paralyzed<=0&&src.stopped<=0)
					if(src:hp>0)
						if(src.poisoned==1)
							usr.damageshow=round(src.mhp/rand(10,20))
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							src.damageshow()
							src.hp-=usr.damageshow
							flick("damage",src)
							if(src.hp<0)
								src.hp=1
						if(src.poisoned==-1)
							usr.healshow=round(src.mhp/rand(10,20))
							if(usr.healshow<=0)
								usr.healshow=1
							if(usr.healshow>9999)
								usr.healshow=9999
							src.healshow()
							src.hp+=usr.healshow
							if(src.hp>src.mhp)
								src.hp=src.mhp
						src:gone=1
						if(usr.party!=null)
							var/counter=0
							targetselect
							var/checkem=0
							var/totalcheckem=0
							counter+=1
							if(counter>=100)
								if(usr==null)
									return
								src:target=usr
								goto attackstart
							if(usr==null&&usr:player2==null&&usr:player3==null&&usr:player4==null)
								src:gone=1
								src:turn=0
								src:overlays-=/obj/selectarrow
								src:deathcheck()
								return
							if(usr!=null)
								totalcheckem+=1
								if(usr:hp<=0)
									checkem+=1
							if(usr.player2!=null)
								totalcheckem+=1
								if(usr.player2:hp<=0)
									checkem+=1
							if(usr.player3!=null)
								totalcheckem+=1
								if(usr.player3:hp<=0)
									checkem+=1
							if(usr.player4!=null)
								totalcheckem+=1
								if(usr.player4:hp<=0)
									checkem+=1
							if(checkem>=totalcheckem)
								src:gone=1
								src:turn=0
								src:overlays-=/obj/selectarrow
								src:deathcheck()
								return
							if(src:tauntedby!=null)
								if(src.tauntedby:hp<=0)
									src.tauntedby=null
								src:target=src:tauntedby
								goto attackstart
							var/random=rand(1,4)
							if(random==1)
								if(usr!=null)
									if(usr:hp>0)
										src:target=usr
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
							if(random==2)
								if(usr.player2!=null)
									if(usr.player2:hp>0)
										src:target=usr.player2
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
							if(random==3)
								if(usr.player3!=null)
									if(usr.player3:hp>0)
										src:target=usr.player3
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
							if(random==4)
								if(usr.player4!=null)
									if(usr.player4:hp>0)
										src:target=usr.player4
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
						else
							if(usr!=null)
								src:target=usr
							else
								return
						attackstart
						src:overlays+=/obj/selectarrow
						sleep(10)
						src:gone=1
						src:turn=0
						src:overlays-=/obj/selectarrow
						sleep(5)
						flick("attack",src)
						sleep(5)
						if(usr!=null)
							usr.playsound='attack.wav'
							usr.damageshow=(src:str-src:target:def+rand(-1,2))
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							var/miss=rand(1,10)
							if(miss==5||src:target:hiding==2)
								usr.damageshow="Miss"
							var/speedcheck=src.dex-src:target:agi
							if(speedcheck<=(-10))
								if(usr.damageshow=="Miss")
									usr.damageshow=rand(1,25)
								else
									usr.damageshow="Miss"
							src:target:damageshow()
							if(usr.damageshow=="Miss")
								goto miss
							usr.playsound()
							src:target:hp-=usr.damageshow
							flick("damage",src:target)
							miss
							sleep(5)
							src:target:deathcheck()
							return
						else
							return

				else
					src.gone=1
					src:turn=0
					src.paralyzed-=1
					src.stopped-=1
					src.turncounter()

		teamatetargetselect(/**/)
			if(src:gone==0)
				if(src.paralyzed<=0&&src.stopped<=0)
					if(src:hp>0)
						src:gone=1
						if(src.party==1||src.npccontrol==1)
							var/counter=0
							targetselect
							if(counter>=100)
								if(usr==null)
									return
								src:target=usr
								goto attackstart
							var/checkem=0
							var/totalcheckem=0
							if(usr:player5==null&&usr:player6==null&&usr:player7==null&&usr:player8==null)
								src:gone=1
								src:turn=0
								src:overlays-=/obj/selectarrow
								src:deathcheck()
								return
							if(usr.player5!=null)
								totalcheckem+=1
								if(usr.player5:hp<=0)
									checkem+=1
							if(usr.player6!=null)
								totalcheckem+=1
								if(usr.player6:hp<=0)
									checkem+=1
							if(usr.player7!=null)
								totalcheckem+=1
								if(usr.player7:hp<=0)
									checkem+=1
							if(usr.player8!=null)
								totalcheckem+=1
								if(usr.player8:hp<=0)
									checkem+=1
							if(checkem>=totalcheckem)
								src:gone=1
								src:turn=0
								src:overlays-=/obj/selectarrow
								src:deathcheck()
								return
							var/random=rand(1,4)
							if(random==1)
								if(usr:player5!=null)
									if(usr.player5:hp>0)
										src:target=usr:player5
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
							if(random==2)
								if(usr.player6!=null)
									if(usr.player6:hp>0)
										src:target=usr.player6
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
							if(random==3)
								if(usr.player7!=null)
									if(usr.player7:hp>0)
										src:target=usr.player7
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
							if(random==4)
								if(usr.player8!=null)
									if(usr.player8:hp>0)
										src:target=usr.player8
										goto attackstart
									else
										goto targetselect
								else
									goto targetselect
						else
							src:target=usr
						attackstart
						sleep(10)
						src:gone=1
						src:turn=0
						src:overlays-=/obj/selectarrow
						sleep(5)
						flick("attack",src)
						sleep(5)
						if(usr!=null)
							usr.playsound='attack.wav'
							usr.damageshow=(src:str-src:target:def+rand(-1,2))
							if(usr.damageshow<=0)
								usr.damageshow=1
							if(usr.damageshow>9999)
								usr.damageshow=9999
							var/miss=rand(1,10)
							if(miss==5||src:target:hiding==2)
								usr.damageshow="Miss"
							var/speedcheck=src.dex-src:target:agi
							if(speedcheck<=(-10))
								if(usr.damageshow=="Miss")
									usr.damageshow=rand(1,25)
								else
									usr.damageshow="Miss"
							src:target:damageshow()
							if(usr.damageshow=="Miss")
								goto miss
							usr.playsound()
							src:target:hp-=usr.damageshow
							flick("damage",src:target)
							miss
							sleep(5)
							src:target:deathcheck()
							return
						else
							return
				else
					src.gone=1
					src.paralyzed-=1
					src.stopped-=1
					src.turncounter()

mob/proc/tempdeathcheck()
	if(usr==null||src==null)
		return
	if(usr.partyleader==null)
		return
	if(src.chartype=="Monster"||src.chartype=="Boss")
		if(src.hp<=0)
			src.z=99
			usr.partyleader:enemies-=1


mob
	proc
		victory()
			if(src:hp>0)
				src:icon_state="victory"
				if(src:key)
					src:battletalkbox()
					src:battleshowtext()
				src:exp+=src:partyleader:expg
				src:gold+=src:partyleader:goldg
			src:levelcheck()
mob
	proc
		victory1()
			src:loc=usr.partyleader:loc
			if(src:key)
				src:client:eye=src
			src:icon_state=""
			if(src:key)
				src:hudremove()
			if(src:music==1)
				src<<sound(src:song,1)

mob/proc/deathcheck(/**/)
	if(usr==null||src==null)
		return
	if(usr.partyleader==null)
		return
	if(src.guardianangel==1)
		if(src.hp<=0)
			src.poisoned=0
			src.paralyzed=0
			src.stopped=0
			src.hp=src.mhp
			src.guardianangel=0
			var/obj/SO=new/obj/spellover
			SO.loc=src:loc
			flick("res",SO)
			sleep(20)
			src.icon_state="Battle"
			del SO
			if(src.pvp==1)
				src.pvpturncounter()
			else
				src.turncounter()
			return
	var/gohereanyway=0
	if(src.chartype=="Just Tamed"&&src.pvp!=1)
		src.chartype="Tamed"
		if(src.hp<=0)
			gohereanyway=2
			goto done
		if(usr.partyleader:enemies<=0)
			gohereanyway=1
		done
	if(src.chartype=="Monster"||gohereanyway==1||src.chartype=="Boss")
		if(src.hp<=0||gohereanyway==1)
			src.z=99
			usr.partyleader:enemies-=1
			if(usr.partyleader:enemies<=0)
				usr.playsound='victory.mid'
				usr.playsound()
				usr.partyleader:battlefield=null
				usr.partyleader:battleset=0
				usr.partyleader:showtext="You gained [usr.partyleader:expg] exp and [usr.partyleader:goldg] gold!~"
				usr.partyleader:victory()
				if(usr.partyleader:player2!=null)
					if(usr.partyleader:player2:hp>0)
						usr.partyleader:player2:victory()
				if(usr.partyleader:player3!=null)
					if(usr.partyleader:player3:hp>0)
						usr.partyleader:player3:victory()
				if(usr.partyleader:player4!=null)
					if(usr.partyleader:player4:hp>0)
						usr.partyleader:player4:victory()
				sleep(50)
				usr.partyleader:battlefield=null
				if(usr.partyleader:lastz==4)
					usr.partyleader:steps=rand(5,10)
				else
					usr.partyleader:steps=rand(15,20)
				if(usr.partyleader:key)
					usr.partyleader:client:eye=usr.partyleader
				usr.partyleader:loc=locate(usr.partyleader:lastx,usr.partyleader:lasty,usr.partyleader:lastz)
				usr.partyleader:movable=0
				usr.partyleader:icon_state=""
				if(usr.partyleader:key)
					usr.partyleader:hudremove()
				if(usr.partyleader:music==1)
					usr.partyleader<<sound(usr.partyleader:song,1)
				if(usr.partyleader:player2!=null)
					usr.partyleader:player2:victory1()
				if(usr.partyleader:player3!=null)
					usr.partyleader:player3:victory1()
				if(usr.partyleader:player4!=null)
					usr.partyleader:player4:victory1()
				if(usr.partyleader:player5!=null)
					del(usr.partyleader:player5)
				if(usr.partyleader:player6!=null)
					del(usr.partyleader:player6)
				if(usr.partyleader:player7!=null)
					del(usr.partyleader:player7)
				if(usr.partyleader:player8!=null)
					del(usr.partyleader:player8)
				return
			else
				if(usr.pvp==1)
					usr.pvpturncounter()
				else
					usr.turncounter()
			return
		else
			if(usr.pvp==1)
				usr.pvpturncounter()
			else
				usr.turncounter()
			return
	else
		if(src.hp<=0)
			var/maxdeaths=1
			var/deaths=0
			src.poisoned=0
			src.paralyzed=0
			src.stopped=0
			src.hp=0
			src.icon_state="dead"
			if(src.partyleader:hp<=0)
				deaths+=1
			if(src.partyleader:player2!=null)
				maxdeaths+=1
				if(src.partyleader:player2:hp<=0)
					deaths+=1
			if(src.partyleader:player3!=null)
				maxdeaths+=1
				if(src.partyleader:player3:hp<=0)
					deaths+=1
			if(src.partyleader:player4!=null)
				maxdeaths+=1
				if(src.partyleader:player4:hp<=0)
					deaths+=1
			if(maxdeaths==deaths)
				if(usr.pvp==1)
					goto skipdeath
				usr.partyleader:battleset=0
				usr.partyleader:battlefield=null
				usr.partyleader:showtext="You have been defeated~"
				usr.partyleader:playsound='gameover.mid'
				usr.partyleader:playsound()
				usr.partyleader:battletalkbox()
				usr.partyleader:battleshowtext()
				if(usr.partyleader:player2!=null&&usr.partyleader:player2:key)
					usr.partyleader:player2:battletalkbox()
					usr.partyleader:player2:battleshowtext()
				if(usr.partyleader:player3!=null&&usr.partyleader:player3:key)
					usr.partyleader:player3:battletalkbox()
					usr.partyleader:player3:battleshowtext()
				if(usr.partyleader:player4!=null&&usr.partyleader:player4:key)
					usr.partyleader:player4:battletalkbox()
					usr.partyleader:player4:battleshowtext()
				sleep(40)
				skipdeath
				sleep(10)
				usr.partyleader:battlefield=null
				usr.partyleader:enemies=0
				usr.partyleader:maxenemies=0
				usr.partyleader:hp=usr.partyleader:mhp
				usr.partyleader:client:eye=usr.partyleader
				if(usr.pvp==1)
					usr.partyleader:loc=locate(usr.partyleader:lastx,usr.partyleader:lasty,usr.partyleader:lastz)
				else
					usr.partyleader:loc=locate(usr.partyleader:respx,usr.partyleader:respy,usr.partyleader:respz)
				usr.partyleader:safe=1
				usr.partyleader:movable=0
				usr.partyleader:icon_state=""
				if(usr.partyleader:lastz==4)
					usr.partyleader:steps=rand(5,10)
				else
					usr.partyleader:steps=rand(15,20)
				usr.partyleader:hudremove()
				if(usr.partyleader:music==1)
					usr.partyleader:song='world1.mid'
					usr.partyleader<<sound(usr.partyleader:song,1)
				if(usr.partyleader:player2!=null)
					usr.partyleader:player2:defeat()
				if(usr.partyleader:player3!=null)
					usr.partyleader:player3:defeat()
				if(usr.partyleader:player4!=null)
					usr.partyleader:player4:defeat()
				if(usr.pvp==1)
					goto pvpcheck1
				if(usr.partyleader:player5!=null)
					del(usr.partyleader:player5)
				if(usr.partyleader:player6!=null)
					del(usr.partyleader:player6)
				if(usr.partyleader:player7!=null)
					del(usr.partyleader:player7)
				if(usr.partyleader:player8!=null)
					del(usr.partyleader:player8)
				if(usr.partyleader:player2!=null)
					if(usr.partyleader:player2:name=="Aulderaun Guard")
						usr.partyleader:delparty()
				pvpcheck1
				if(usr.pvp==1)
					if(usr.pvp1!=null)
						usr.pvp1:endbattle()
					if(usr.pvp2!=null)
						usr.pvp2:endbattle()
					if(usr.pvp3!=null)
						usr.pvp3:endbattle()
					if(usr.pvp4!=null)
						usr.pvp4:endbattle()
					if(usr.pvp5!=null)
						usr.pvp5:endbattle()
					if(usr.pvp6!=null)
						usr.pvp6:endbattle()
					if(usr.pvp7!=null)
						usr.pvp7:endbattle()
					if(usr.pvp8!=null)
						usr.pvp8:endbattle()
					usr.pvp1=null
					usr.pvp2=null
					usr.pvp3=null
					usr.pvp4=null
					usr.pvp5=null
					usr.pvp6=null
					usr.pvp7=null
					usr.pvp8=null
				return
			else
				if(usr.pvp==1)
					usr.pvpturncounter()
				else
					usr.turncounter()
				return
		else
			if(usr.pvp==1)
				usr.pvpturncounter()
			else
				usr.turncounter()
			return

mob
	proc
		defeat()
			src:hp=src:mhp
			src:loc=src.partyleader:loc
			if(src:key)
				src:client:eye=src
				src:hudremove()
			src:icon_state=""
			if(src:music==1)
				src<<sound(src:song,1)

mob
	proc
		delparty()
			src=src.partyleader
			src.party=0
			src.hp=src.mhp
			del src.partyleader:player2
			del src.partyleader:player3
			del src.partyleader:player4
			src.partyleader:player2=null
			src.partyleader:player3=null
			src.partyleader:player4=null
			src.showtext="Ugh... The same dream again...~"
			src.showtext2="Ive got to get to Aulderaun to warn the King~"
			src.showtext3="Im almost there now... It should be     North just past the Mountains~"
			src.talkbox()
			src.showtext()

mob
	Click()
		if(usr.targeting=="attack")
			if(src.chartype=="Monster"||src.chartype=="Boss"||src.pvp==1)
				for(var/obj/hud/battle/topmen/H in usr.client.screen)
					del H
				usr.gone=1
				usr.turn=0
				usr<<sound('choose.wav')
				usr.overlays-=/obj/selectarrow
				usr.commandremove()
				usr.targeting=null
				sleep(5)
				flick("attack",usr)
				sleep(5)
				usr.playsound='attack.wav'
				usr.damageshow=usr.str-src.def+rand(-1,2)
				if(usr.damageshow<=0)
					usr.damageshow=1
				if(usr.damageshow>9999)
					usr.damageshow=9999
				var/miss=rand(1,10)
				if(miss==5||src:hiding==2)
					usr.damageshow="Miss"
				var/speedcheck=usr.dex-src.agi
				if(speedcheck<=(-10))
					if(usr.damageshow=="Miss")
						usr.damageshow=rand(1,25)
					else
						usr.damageshow="Miss"
				src.damageshow()
				if(usr.damageshow=="Miss")
					goto miss
				usr.playsound()
				src.hp-=usr.damageshow
				flick("damage",src)
				miss
				sleep(5)
				src.deathcheck()
				return
			else
				usr<<sound('no.wav')
				for(var/obj/hud/battle/topmen/H in usr.client.screen)
					del H
				usr.partyleader:showtext="Select ENEMY target to attack~"
				usr.battletalkbox()
				usr.battleplayershowtext()
				return
		else
			//profile
			if(src.key)
				var/tnl=src.nexp-src.exp
				usr<<browse({"
					<html><title>[src.key]'s Profile</title><body bgcolor="#191970" text="#D3D3D3">
					<B><center>
					[src.name] {[src.guild]}
					<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
					<TR>
					<td align="center"><b>HP: [src.hp]/[src.mhp]</TD>
					<td align="center"><b>MP: [src.mp]/[src.mmp]</TD>
					<td align="center"><b>SP: [src.cp]</TD>
					</TR>
					</table><br>
					<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
					<TR>
					<td align="center"><b>Gold: [src.gold]</TD>
					<td align="center"><b>Level: [src.level]</TD>
					<td align="center"><b>Exp Needed: [tnl]</TD>
					</TR>
					</table><br>
					<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
					<tr>
					<td align="center"><b>Strength: [src.str]/[src.mstr]</TD>
					<td align="center"><b>Defense:[src.def]/[src.mdef]</TD>
					</tr>
					<tr>
					<td align="center"><b>Magic: [src.mgc]/[src.mmgc]</TD>
					<td align="center"><b>Magic Defense: [src.mgcdef]/[src.mmgcdef]</TD>
					</tr>
					<tr>
					<td align="center"><b>Dexterity: [src.dex]/[src.mdex]</TD>
					<td align="center"><b>Agility: [src.agi]/[src.magi]</TD>
					</tr>
					</table><br>
					<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
					<tr>
					<td align="center"><b>HP Gain:<br>[src.minhpup]-[src.maxhpup]</TD>
					<td align="center"><b>MP Gain:<br>[src.minmpup]-[src.maxmpup]</TD>
					</tr>
					<tr>
					<td align="center"><b>Strength Gain:<br>[src.minstrup]-[src.maxstrup]</TD>
					<td align="center"><b>Defense Gain:<br>[src.mindefup]-[src.maxdefup]</TD>
					</tr>
					<tr>
					<td align="center"><b>Magic Gain:<br>[src.minmgcup]-[src.maxmgcup]</TD>
					<td align="center"><b>Magic Defense Gain:<br>[src.minmgcdefup]-[src.maxmgcdefup]</TD>
					</tr>
					<tr>
					<td align="center"><b>Dexterity Gain:<br>[src.mindexup]-[src.maxdexup]</TD>
					<td align="center"><b>Agility Gain:<br>[src.minagiup]-[src.maxagiup]</TD>
					</tr>
					</table><br>
					<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
					<tr>
					<td align="center"><b>Description:</TD>
					</tr>
					<tr>
					<td align="center"><b>A [src.sex] [src.race] currently training as a [src.class]<p>
					[src.playerdescription]</TD>
					</tr>
					</table>
					</table><br>
					<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
					<tr>
					<td align="center"><b>Story Point:</TD>
					</tr>
					<tr>
					<td align="center"><b>[src.storypoint]</TD>
					</tr>
					</table>
					"},"window=Player Profile;file=Player Profile;display=1;clear=0;size=300x300;border=0;can_close=1;can_resize=1;can_minimize=1;titlebar=1")

mob/proc/teamateskillselect(/**/)
	var/skillchoices=new/list()
	for(var/obj/skills/O in src)
		skillchoices+=O.name
	skillchoices+="Cancel"
	skillselect
	var/skillchoice=input("Select Skill to Use","NPC Skills")as anything in skillchoices
	usr.tempskillname=skillchoice
	if(skillchoice=="Cancel")
		if(src.z==2)
			view()<<"[src]'s turn has been passed"
			src.gone=1
			src.overlays-=/obj/selectarrow
			src.targeting=null
			if(usr.pvp==1)
				usr.pvpturncounter()
			else
				usr.turncounter()
			return
		else
			return
	if(skillchoice=="Animate Dead")
		src.animatedeadproc()
		return
	if(skillchoice=="Scan")
		src.scanproc()
		return
	if(skillchoice=="Meditate")
		src.meditateproc()
		return
	if(skillchoice=="Regen")
		src.regenproc()
		return
	if(skillchoice=="Res")
		src.resproc()
		return
	if(skillchoice=="MeRes")
		src.meresproc()
		return
	if(skillchoice=="GiRes")
		src.giresproc()
		return
	if(skillchoice=="Full Res")
		src.fullresproc()
		return
	if(skillchoice=="Rev")
		src.revproc()
		return
	if(skillchoice=="MeRev")
		src.merevproc()
		return
	if(skillchoice=="GiRev")
		src.girevproc()
		return
	if(skillchoice=="Full Rev")
		src.fullrevproc()
		return
	if(skillchoice=="Guardian Angel")
		src.guardianangelproc()
		return
	if(skillchoice=="Sacrifice")
		src.sacrificeproc()
		return
	if(skillchoice=="Chakra")
		src.chakraproc()
		return
	if(skillchoice=="Back Stab"||skillchoice=="Stealth Attack")
		src.backstabproc()
		return
	if(skillchoice=="Fire")
		src.fireproc()
		return
	if(skillchoice=="Magus")
		src.magusproc()
		return
	if(skillchoice=="Ice Shard")
		src.iceshardproc()
		return
	if(skillchoice=="Ray")
		src.rayproc()
		return
	if(skillchoice=="Holy")
		src.holyproc()
		return
	if(skillchoice=="Slash")
		src.slashproc()
		return
	if(skillchoice=="Twin Slash")
		src.twinslashproc()
		return
	if(skillchoice=="Peirce")
		src.peirceproc()
		return
	if(skillchoice=="Mana Shot")
		src.manashotproc()
		return
	if(skillchoice=="Arrow Flurry")
		src.arrowflurryproc()
		return
	if(skillchoice=="Mana Blow")
		src.manablowproc()
		return
	if(skillchoice=="Paralyze")
		src.paralyzeproc()
		return
	if(skillchoice=="Stop")
		src.stopproc()
		return
	if(skillchoice=="Poison"||skillchoice=="Poison Powder"||skillchoice=="Harm")
		src.poisonproc()
		return
	if(skillchoice=="Hide")
		src.hideproc()
		return
	if(skillchoice=="Leech")
		src.leechproc()
		return
	if(skillchoice=="Tame")
		src.tameproc()
		return
	if(skillchoice=="Steal")
		src.stealproc()
		return
	if(skillchoice=="Taunt")
		src.tauntproc()
		return
	else
		usr<<"This skill has not yet been added for NPCs"
		goto skillselect
		return