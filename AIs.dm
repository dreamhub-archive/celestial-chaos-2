/*		src.mhp=((10/2)*(2**src.level))+rand(-2,2)
		src.hp=src.mhp
		src.mmp=((10/2)*(2**src.level))+rand(-2,2)
		src.mp=src.mmp
		src.mdef=((5/2)*(2**src.level))+rand(-2,2)
		src.def=src.mdef
		src.mstr=((5/2)*(2**src.level))+rand(-2,2)
		src.str=src.mstr
		src.mmgc=((5/2)*(2**src.level))+rand(-2,2)
		src.mgc=src.mmgc
		src.mmgcdef=((5/2)*(2**src.level))+rand(-2,2)
		src.mgcdef=src.mmgcdef
		src.magi=((5/2)*(2**src.level))+rand(-2,2)
		src.agi=src.magi
		src.mdex=((5/2)*(2**src.level))+rand(-2,2)
		src.dex=src.mdex
		src.sp=((1/2)*(2**src.level))+rand(0,1)
		src.exp=((5/2)*(2**src.level))+rand(0,5)
		src.gold=((10/2)*(2**src.level))+rand(0,10)
*/
/*		src.mhp=(10*(2*src.level))+rand(-2,2)
		src.hp=src.mhp
		src.mmp=(10*(2*src.level))+rand(-2,2)
		src.mp=src.mmp
		src.mdef=(5*(1*src.level))+rand(-2,2)
		src.def=src.mdef
		src.mstr=(5*(2*src.level))+rand(-2,2)
		src.str=src.mstr
		src.mmgc=(5*(2*src.level))+rand(-2,2)
		src.mgc=src.mmgc
		src.mmgcdef=(5*(2*src.level))+rand(-2,2)
		src.mgcdef=src.mmgcdef
		src.magi=(5*(2*src.level))+rand(-2,2)
		src.agi=src.magi
		src.mdex=(5*(2*src.level))+rand(-2,2)
		src.dex=src.mdex
		src.sp=(1*(2*src.level))+rand(0,1)
*/
//enemies
mob/enemy
	New()
		src.mmp=(10*(2*src.level))+rand(-2,2)
		src.mp=src.mmp
		src.mdef=(5*(1*src.level))+rand(-2,2)+(1*src.level)
		src.def=src.mdef
		src.mstr=(6*(1*src.level))+rand(-2,2)+(11*src.level)
		src.str=src.mstr
		src.mmgc=(5*(2*src.level))+rand(-2,2)
		src.mgc=src.mmgc
		src.mmgcdef=(5*(1*src.level))+rand(-2,2)
		src.mgcdef=src.mmgcdef
		src.magi=(rand(3,6)*(1*src.level))+rand(-2,2)
		src.agi=src.magi
		src.mdex=(rand(3,6)*(1*src.level))+rand(-2,2)
		src.dex=src.mdex
		src.cp=(1*(2*src.level))+rand(0,1)
		if(src.chartype=="Boss"&&src.name!="Jordan")
			src.mhp=src.hp
			var/xis=5
			var/yis=5
			var/ypix=0
			var/xpix=32
			spoot
			var/obj/p1=new/obj/spellover
			p1.icon=src.icon
			p1.icon_state="[xis],[yis]"
			p1.pixel_y=ypix
			p1.pixel_x=xpix
			src.underlays+=p1
			yis-=1
			ypix-=32
			if(yis==0)
				yis=5
				xis-=1
				ypix=0
				xpix-=32
			if(xis==0)
				return
			goto spoot
		src.exp=(src.level*rand(35,40))
		src.gold=(src.level*rand(5,10))
		src.exp+=rand(-1,1)
		src.gold+=rand(-1,1)
		src.mhp=(11*(2*src.level))+rand(-2,5)*5
		src.hp=src.mhp
		src.addname()
	DblClick()
		if(src!=null)
			if(src.owner==usr)
				if(usr.player2==src||usr.player3==src||usr.player4==src)
					usr<<"[src] is already in your party!"
					return
				if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
					if(usr.partyleader==usr)
						if(usr.player2==null||usr.player3==null||usr.player4==null)
							usr.turn=0
							usr.party=1
							usr.verbs-=/mob/player/Party/verb/Leave_Party
							src.icon_state=usr.icon_state
							src.loc=usr.loc
							src.party=1
							src.partyleader=usr
							src.owner=usr
							src.locked=1
							view()<<"[usr] calls on [src] to join their party"
							var/obj/SO=new/obj/spellover
							SO.loc=src:loc
							flick("res",SO)
							spawn(20)
								del SO
								if(usr.cancast==1)
									usr.cancast=0
									usr:deathcheck()
						if(usr.player2==null)
							usr.player2=src
							return
						if(usr.player3==null)
							usr.player3=src
							return
						if(usr.player4==null)
							usr.player4=src
							return
						else
							usr<<"Your party is already full!"
							return
					else
						usr<<"You must be the party leader to call this NPC"
	verb
		Take_Gold()
			set src in oview(1)
			if(src.owner==usr)
				usr.gold+=src.gold
				usr<<"You take [src.gold] gold from [src]"
				src.gold=0
		Save_Teamate()
			set src in oview(1)
			if(src.owner==usr)
				switch(input("Save [src] in which slot?")in list("Slot 2","Slot 3","Slot 4","Slot 5","Cancel"))
					if("Slot 2")
						if(usr.savedplayer2!=null)
							switch(alert(usr,"Overwrite [usr.savedplayer2]","File Overwrite","Yes","No"))
								if("No")
									return
						usr.savedplayer2=src
						usr<<"[src] saved in the second slot"
					if("Slot 3")
						if(usr.savedplayer3!=null)
							switch(alert(usr,"Overwrite [usr.savedplayer3]","File Overwrite","Yes","No"))
								if("No")
									return
						usr.savedplayer3=src
						usr<<"[src] saved in the third slot"
					if("Slot 4")
						if(usr.savedplayer4!=null)
							switch(alert(usr,"Overwrite [usr.savedplayer4]","File Overwrite","Yes","No"))
								if("No")
									return
						usr.savedplayer4=src
						usr<<"[src] saved in the fourth slot"
					if("Slot 5")
						if(usr.savedplayer5!=null)
							switch(alert(usr,"Overwrite [usr.savedplayer5]","File Overwrite","Yes","No"))
								if("No")
									return
						usr.savedplayer5=src
						usr<<"[src] saved in the fifth slot"
		Dismiss()
			set src in oview(1)
			if(src.partyleader==usr)
				if(usr.z!=2)
					switch(alert(usr,"Are you sure you want to dismiss this NPC? Any unsaved changes will be lost!","Dissmiss Check","Yes","No"))
						if("Yes")
							if(src==usr.savedplayer2||src==usr.savedplayer3||src==usr.savedplayer4||src==usr.savedplayer5)
								if(src.partyleader:player2==src)
									src.partyleader:player2=src.partyleader:player3
									src.partyleader:player3=src.partyleader:player4
									src.partyleader:player4=null
									goto next
								if(src.partyleader:player3==src)
									src.partyleader:player3=src.partyleader:player4
									src.partyleader:player4=null
									goto next
								if(src.partyleader:player4==src)
									src.partyleader:player4=null
								next
								usr<<"[src] Dismissed"
								src.loc=usr
								if(usr.player2==null)
									usr.party=null
									usr.movable=0
									usr.density=1
									usr.verbs+=/mob/player/Party/verb/Join
									usr.verbs+=/mob/player/Party/verb/Unlock
									usr.verbs-=/mob/player/Party/verb/Leave_Party
							else
								if(src.partyleader:player2==src)
									src.partyleader:player2=src.partyleader:player3
									src.partyleader:player3=src.partyleader:player4
									src.partyleader:player4=null
									goto next
								if(src.partyleader:player3==src)
									src.partyleader:player3=src.partyleader:player4
									src.partyleader:player4=null
									goto next
								if(src.partyleader:player4==src)
									src.partyleader:player4=null
								next
								usr<<"[src] Dismissed"
								if(usr.player2==null)
									usr.party=null
									usr.movable=0
									usr.density=1
									usr.verbs+=/mob/player/Party/verb/Join
									usr.verbs+=/mob/player/Party/verb/Unlock
									usr.verbs-=/mob/player/Party/verb/Leave_Party
								del src
				else
					usr<<"Wait untill the battle is over!"
			else
				usr<<"They arent in your party!"
//bosses
	Sephiroth
		icon='bossseph.dmi'
		icon_state="5,5"
		chartype="Boss"
		hp=100000
		level=100
		exp=9999
		gold=9999
	Cave_Golem
		icon='Golem.bmp'
		icon_state="5,5"
		chartype="Boss"
		hp=2500
		level=5
		exp=500
		gold=100
	Jordan
		icon='enemyJordan.dmi'
		icon_state="5,5"
		chartype="Boss"
		hp=5000
		level=5
		exp=350
		gold=100
//enemies
	//normals
	Wraith_of_Death
		icon='enemydeathskeleton.dmi'
		icon_state=""
		chartype="Monster"
		level=9
	Death
		icon='enemydeath.dmi'
		icon_state=""
		chartype="Monster"
		level=8
	/**/
	Ghost
		icon='enemyghost.dmi'
		icon_state=""
		chartype="Monster"
		level=50
	Snow_Rabbit
		icon='enemyrabbit.dmi'
		icon_state=""
		chartype="Monster"
		level=25
	Desert_Rat
		icon='enemyrat.dmi'
		icon_state=""
		chartype="Monster"
		level=20
	Marauder
		icon='enemymarauder.dmi'
		icon_state=""
		chartype="Monster"
		level=14
	Moss_Bat
		icon='enemybat.dmi'
		icon_state=""
		chartype="Monster"
		level=13
	Forest_Bat
		icon='enemybat.dmi'
		icon_state=""
		chartype="Monster"
		level=13
	Farx
		icon='enemyfarx.dmi'
		icon_state=""
		chartype="Monster"
		level=12
	Mech_Knight
		icon='enemymechknight.dmi'
		icon_state=""
		chartype="Monster"
		level=11
	Harpy
		icon='enemyharpy.dmi'
		icon_state=""
		chartype="Monster"
		level=10
	Chimera
		icon='enemychimera.dmi'
		icon_state=""
		chartype="Monster"
		level=7
	Skeleton_Warrior
		icon='enemyskeletonwarrior.dmi'
		icon_state=""
		chartype="Monster"
		level=6
	Dragon_Lord
		icon='enemydragonlord.dmi'
		icon_state=""
		chartype="Monster"
		level=5
	Fire_Dragon
		icon='enemyfiredragon.dmi'
		icon_state=""
		chartype="Monster"
		level=5
	Ice_Dragon
		icon='enemyicedragon.dmi'
		icon_state=""
		chartype="Monster"
		level=4
	Gargoyle
		icon='enemygargoyle.dmi'
		icon_state=""
		chartype="Monster"
		level=4
	Rock_Golem
		icon='enemyrockgolem.dmi'
		icon_state=""
		chartype="Monster"
		level=3
	Bat
		icon='enemybat1.dmi'
		icon_state=""
		chartype="Monster"
		level=2
	Dragon
		icon='enemydragon.dmi'
		icon_state=""
		chartype="Monster"
		level=2
	Slime
		icon='enemyslime.dmi'
		icon_state=""
		chartype="Monster"
		level=1
//npcs
mob
	//teamates
	teamate
		Skeleton
			icon='maleundead.dmi'
			music=0
			density=0
			gold=0
			New()
				src.addname()
		Fairy
			icon='fairy.dmi'
			music=0
			density=0
			gold=0
			New()
				src.addname()
		DblClick()
			if(src!=null)
				if(src.owner==usr)
					if(usr.player2==src||usr.player3==src||usr.player4==src)
						usr<<"[src] is already in your party!"
						return
					if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
						if(usr.partyleader==usr)
							if(usr.player2==null||usr.player3==null||usr.player4==null)
								usr.turn=0
								usr.party=1
								usr.verbs-=/mob/player/Party/verb/Leave_Party
								src.icon_state=usr.icon_state
								src.loc=usr.loc
								src.party=1
								src.partyleader=usr
								src.owner=usr
								src.locked=1
								view()<<"[usr] calls on [src] to join their party"
								var/obj/SO=new/obj/spellover
								SO.loc=src:loc
								flick("res",SO)
								spawn(20)
									del SO
									if(usr.cancast==1)
										usr.cancast=0
										usr:deathcheck()
							if(usr.player2==null)
								usr.player2=src
								return
							if(usr.player3==null)
								usr.player3=src
								return
							if(usr.player4==null)
								usr.player4=src
								return
							else
								usr<<"Your party is already full!"
								return
						else
							usr<<"You must be the party leader to call this NPC"
		verb
			Rename()
				set src in oview(3)
				if(src.owner==usr)
					src.name=input("What is their new name?","NPC Rename","[src.name]")as text
					src.name=copytext(src.name,1,20)
					src.fixoverlays()
			Take_Gold()
				set src in oview(3)
				if(src.owner==usr)
					usr.gold+=src.gold
					usr<<"You take [src.gold] gold from [src]"
					src.gold=0
			Save_Teamate()
				set src in oview(3)
				if(src.owner==usr)
					switch(input("Save [src] in which slot?")in list("Slot 2","Slot 3","Slot 4","Slot 5","Cancel"))
						if("Slot 2")
							if(usr.savedplayer2!=null)
								switch(alert(usr,"Overwrite [usr.savedplayer2]","File Overwrite","Yes","No"))
									if("No")
										return
							usr.savedplayer2=src
							usr<<"[src] saved in the second slot"
						if("Slot 3")
							if(usr.savedplayer3!=null)
								switch(alert(usr,"Overwrite [usr.savedplayer3]","File Overwrite","Yes","No"))
									if("No")
										return
							usr.savedplayer3=src
							usr<<"[src] saved in the third slot"
						if("Slot 4")
							if(usr.savedplayer4!=null)
								switch(alert(usr,"Overwrite [usr.savedplayer4]","File Overwrite","Yes","No"))
									if("No")
										return
							usr.savedplayer4=src
							usr<<"[src] saved in the fourth slot"
						if("Slot 5")
							if(usr.savedplayer5!=null)
								switch(alert(usr,"Overwrite [usr.savedplayer5]","File Overwrite","Yes","No"))
									if("No")
										return
							usr.savedplayer5=src
							usr<<"[src] saved in the fifth slot"

			Dismiss()
				set src in oview(3)
				if(src.partyleader==usr)
					if(usr.z!=2)
						switch(alert(usr,"Are you sure you want to dismiss this NPC? Any unsaved changes will be lost!","Dissmiss Check","Yes","No"))
							if("Yes")
								if(src==usr.savedplayer2||src==usr.savedplayer3||src==usr.savedplayer4||src==usr.savedplayer5)
									if(src.partyleader:player2==src)
										src.partyleader:player2=src.partyleader:player3
										src.partyleader:player3=src.partyleader:player4
										src.partyleader:player4=null
										goto next
									if(src.partyleader:player3==src)
										src.partyleader:player3=src.partyleader:player4
										src.partyleader:player4=null
										goto next
									if(src.partyleader:player4==src)
										src.partyleader:player4=null
									next
									usr<<"[src] Dismissed"
									src.loc=usr
									if(usr.player2==null)
										usr.party=null
										usr.movable=0
										usr.density=1
										usr.verbs+=/mob/player/Party/verb/Join
										usr.verbs+=/mob/player/Party/verb/Unlock
										usr.verbs-=/mob/player/Party/verb/Leave_Party
								else
									if(src.partyleader:player2==src)
										src.partyleader:player2=src.partyleader:player3
										src.partyleader:player3=src.partyleader:player4
										src.partyleader:player4=null
										goto next
									if(src.partyleader:player3==src)
										src.partyleader:player3=src.partyleader:player4
										src.partyleader:player4=null
										goto next
									if(src.partyleader:player4==src)
										src.partyleader:player4=null
									next
									usr<<"[src] Dismissed"
									if(usr.player2==null)
										usr.party=null
										usr.movable=0
										usr.density=1
										usr.verbs+=/mob/player/Party/verb/Join
										usr.verbs+=/mob/player/Party/verb/Unlock
										usr.verbs-=/mob/player/Party/verb/Leave_Party
									del src
					else
						usr<<"Wait untill the battle is over!"
				else
					usr<<"They arent in your party!"
	partner
		density=0
		gold=0
		DblClick()
			if(src!=null)
				if(src.owner==usr)
					if(usr.player2==src||usr.player3==src||usr.player4==src)
						usr<<"[src] is already in your party!"
						return
					if(usr.z!=2)
						if(usr.partyleader==usr)
							if(usr.player2==null||usr.player3==null||usr.player4==null)
								usr.turn=0
								usr.party=1
								usr.verbs-=/mob/player/Party/verb/Leave_Party
								src.icon_state=usr.icon_state
								src.loc=usr.loc
								src.party=1
								src.partyleader=usr
								src.owner=usr
								src.locked=1
								view()<<"[usr] calls on [src] to join their party"
								var/obj/SO=new/obj/spellover
								SO.loc=src:loc
								flick("res",SO)
								spawn(20)
									del SO
									if(usr.cancast==1)
										usr.cancast=0
										usr:deathcheck()
							if(usr.player2==null)
								usr.player2=src
								return
							if(usr.player3==null)
								usr.player3=src
								return
							if(usr.player4==null)
								usr.player4=src
								return
							else
								usr<<"Your party is already full!"
								return
						else
							usr<<"You must be the party leader to call this NPC"
		verb
			Take_Gold()
				set src in oview(3)
				if(src.owner==usr)
					usr.gold+=src.gold
					usr<<"You take [src.gold] gold from [src]"
					src.gold=0
			Dismiss()
				set src in oview(3)
				if(src.partyleader==usr)
					if(usr.z!=2)
						if(src.partyleader:player2==src)
							src.partyleader:player2=src.partyleader:player3
							src.partyleader:player3=src.partyleader:player4
							src.partyleader:player4=null
							goto next
						if(src.partyleader:player3==src)
							src.partyleader:player3=src.partyleader:player4
							src.partyleader:player4=null
							goto next
						if(src.partyleader:player4==src)
							src.partyleader:player4=null
						next
						usr<<"[src] Dismissed"
						src.loc=usr
						if(usr.player2==null)
							usr.party=null
							usr.movable=0
							usr.density=1
							usr.verbs+=/mob/player/Party/verb/Join
							usr.verbs+=/mob/player/Party/verb/Unlock
							usr.verbs-=/mob/player/Party/verb/Leave_Party
					else
						usr<<"Wait untill the battle is over!"
				else
					usr<<"They arent in your party!"
			Stats()
				set src in oview(3)
				usr<<browse({"
					<html><title>(NPC) [src]'s Profile</title><body bgcolor="#191970" text="#D3D3D3">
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
					<td align="center"><b>Exp: [src.exp]/[src.nexp]</TD>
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
					<td align="center"><b>A [src.sex] [src.race] currently training as a [src.class]</TD>
					</tr>
					</table>
					"},"window=Player Profile;file=Player Profile;display=1;clear=0;size=300x300;border=0;can_close=1;can_resize=1;can_minimize=1;titlebar=1")
	//tutorial
	tutorial
		Kalm
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				src.addname()
				var/obj/H='hairmessy.dmi'
				H += rgb(100,100,100)
				src.overlays+=H

			verb
				Talk()
					set src in oview(2)
					if(usr.talking==0)
						usr.tutcomplete=1
						usr.showtext="To continue messages, click the button  that appears in the bottom right corner.~"
						usr.showtext2="Walking into a doorway will take you    to a new room~"
						usr.showtext3="Some doors may be closed, to open them,  stand beside them and click on  them~"
						usr.showtext4="You may now go on to the next room where youll learn about battling~"
						usr.talkbox()
						usr.showtext()

		Voxx
			icon='malehuman.dmi'
			New()
				src.overlays+='emleggings.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='emgloves.dmi'
				src.overlays+='emarmor.dmi'
				var/obj/H='hairhero.dmi'
				src.addname()
				src.overlays+=H
			verb
				Talk()
					set src in oview(1)
					usr.tutcomplete=1
					usr.showtext="Im here to explain battle basics!  So...  pay attention!~"
					usr.showtext2="Battles will start randomly as you move  about the world~"
					usr.showtext3="Once youre in a battle a red arrow will appear over a character when its their turn~"
					usr.showtext4="When its your turn a command list will  appear in the bottom left of the screen~"
					usr.showtext5="Click on a command to select which       action you wish to take~"
					usr.showtext6="To use a Skill right click on it in the  Skills tab and select Use~"
					usr.showtext7="Same with spells, except you use the    Cast Command from the Spells Tab~"
					usr.showtext8="Theres your battle basics, got it? Good! Now get outta here kid!~"
					usr.talkbox()
					usr.showtext()

		Windie
			icon='femalehuman.dmi'
			New()
				src.overlays+='efpants.dmi'
				src.overlays+='efshirt.dmi'
				var/obj/H='hairlong.dmi'
				H += rgb(200,200,50)
				src.addname()
				src.overlays+=H
			verb
				Talk()
					set src in oview(2)
					usr.showtext="Once you talk to me and Jister you'll    be done with the tutorial.~"
					usr.showtext2="I'm going to explain about your pack    and equipment.~"
					usr.showtext3="Clicking on the Pack tab will show      you what items you have~"
					usr.showtext4="To use or equip the items right click   on the item you wish to use~"
					usr.showtext5="That will show the items options, click the action you wish to take~"
					usr.showtext6="To equip items on your partner, use     EoP(Equip on Partner)~"
					usr.showtext7="You can buy more items in shops, Just    use the Shop command~"
					usr.showtext8="When you do, a Shop tab will appear in   your Info, beside your Pack~"
					usr.showtext9="Buy some equipment for your partner     from me and then you can go on~"
					if(usr.gold==1)
						usr.gold=105
					usr.talkbox()
					usr.showtext()
				Shop()
					set src in oview(2)
					usr.shoping=1
					var/obj/I1=new/obj/equipment/shop/Pants
					I1.loc=src
					var/obj/I2=new/obj/equipment/shop/Shirt
					I2.loc=src
					usr.shopstock=new/list()
					for(var/obj/equipment/shop/O in src)
						usr.shopstock+=O
					usr.contents+=usr.shopstock
		Jister
			icon='femalehuman.dmi'
			New()
				src.overlays+='efpants.dmi'
				src.overlays+='efshirt.dmi'
				var/obj/H='hairlong.dmi'
				H += rgb(150,150,0)
				src.addname()
				src.overlays+=H
			verb
				Talk()
					set src in oview(2)
					if(usr.cp==(-1))
						alert("You have just received 20 SP! If you do not use 10 of them to learn Recall you will not be able to begin playing the game","!!!Very Important!!!")
						usr.cp=20
					usr.tutcomplete=1
					usr.showtext="This is the final part of the            Tutorial.~"
					usr.showtext2="I'm going to teach you about stats      and skills~"
					usr.showtext3="First off, to view your basic stats,    simply left-click on yourself~"
					usr.showtext4="When you gain levels you will receive   SP(Skill Points)~"
					usr.showtext5="These can be used to learn Skills in    your Skill Book~"
					usr.showtext6="Using the Skill Book command will       show you your Book~"
					usr.showtext7="Clicking the Exit icon in the bottom    right will exit your Book.~"
					usr.showtext8="I've given you some SP, use them to     Learn Recall.~"
					usr.showtext9="Casting Recall from here will Start     the Game, Good Luck!~"
					usr.talkbox()
					usr.showtext()
	//quest
	Quest
		Sephiroth
			icon='sephiroth.dmi'
			New()
				src.addname()
			verb
				Talk()
					set src in oview(1)
					usr.showtext="You dare challenge me!?~"
					usr.talkbox()
					usr.showtext()
					switch(alert("Challenge Him?","Challenge Sephiroth","Yes","No"))
						if("Yes")
							for(var/obj/hud/O in usr.client.screen)
								del O
							usr.movable=1
							usr.battleset=1
							usr.setenemy1=new/mob/enemy/Sephiroth
							usr.setenemy2=null
							usr.setenemy3=null
							usr.setenemy4=null
							sleep(5)
							usr.battlestart()
	//random
	Random
		Citizen
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				var/hair=rand(1,3)
				if(hair==1)
					H='hairmessy.dmi'
				else
					H='hairhero.dmi'
				src.addname()
				H += rgb(rand(0,255),rand(0,255),rand(0,255))
				src.overlays+=H
				wander()
			proc/wander()
				set background=1
				while(src)
					walk_rand(src,rand(5,30))
					sleep(5)
			verb
				Talk()
					set src in oview(1)
					usr.showtext="Nice day isnt it?~"
					usr.talkbox()
					usr.showtext()
		Emnet_Guard
			icon='maledarkelf.dmi'
			chartype="Sorry, This area is off limits for the time being~"
			New()
				src.overlays+='emleggings.dmi'
				src.overlays+='emplatemail.dmi'
				src.overlays+='emgreaves.dmi'
				src.overlays+='emgauntlets.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(rand(0,0),rand(0,0),rand(0,0))
				src.overlays+=H
				src.overlays+='emsword.dmi'
			verb
				Talk()
					set src in oview(1)
					if(src.z!=2)
						usr.showtext=src.chartype
						usr.talkbox()
						usr.showtext()
		Aulderaun_Guard
			icon='malehuman.dmi'
			chartype="Sorry, I can't allow you to pass~"
			New()
				src.overlays+='emleggings.dmi'
				src.overlays+='emaulderaunarmor.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(rand(0,255),rand(0,255),rand(0,255))
				src.overlays+=H
				src.overlays+='emsword.dmi'
			verb
				Talk()
					set src in oview(1)
					if(src.z!=2)
						usr.showtext=src.chartype
						usr.talkbox()
						usr.showtext()
		King_Aulderaun
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emaulderaunarmor.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='emgloves.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(100,100,100)
				src.overlays+=H
			verb
				Talk()
					set src in oview(1)
					if("gotStrai" in usr.moviesseen)
						usr.showtext="Anything you require will be provided if possible.~"
						usr.talkbox()
						usr.showtext()
						return
					else
						usr.loc=locate(src.x,src.y-1,src.z)
						usr.dir=NORTH
						usr.kingscene()
		Traveler
			icon='femalehuman.dmi'
			New()
				src.overlays+='efpants.dmi'
				src.overlays+='efshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairlong.dmi'
				src.addname()
				H += rgb(100,55,55)
				src.overlays+=H
				wander()
			proc/wander()
				set background=1
				while(src)
					walk_rand(src,rand(5,30))
					sleep(5)
			verb
				Talk()
					set src in oview(1)
					usr.showtext="This town definetly has the best Inn.~"
					usr.talkbox()
					usr.showtext()
		Drunk
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(100,100,100)
				src.overlays+=H
				dir=NORTH
			verb
				Talk()
					set src in oview(1)
					usr.showtext="Huh? Whataya want? Bring me another beer~"
					usr.talkbox()
					usr.showtext()
		Boy_Friend
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(25,25,5)
				src.overlays+=H
				dir=EAST
			verb
				Talk()
					set src in oview(1)
					usr.showtext="I love you.~"
					usr.talkbox()
					usr.showtext()
		Girl_Friend
			icon='femalehuman.dmi'
			New()
				src.overlays+='efpants.dmi'
				src.overlays+='efshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairlong.dmi'
				src.addname()
				H += rgb(150,150,5)
				src.overlays+=H
				dir=WEST
			verb
				Talk()
					set src in oview(1)
					usr.showtext="I love you.~"
					usr.talkbox()
					usr.showtext()
		Shopper
			icon='malehuman.dmi'
			New()
				src.overlays+='emleggings.dmi'
				src.overlays+='emarmor.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(5,5,5)
				src.overlays+=H
				dir=NORTH
			verb
				Talk()
					set src in oview(1)
					usr.showtext="This place needs some decent equipment.~"
					usr.talkbox()
					usr.showtext()
		Xeller
			icon='femalehuman.dmi'
			New()
				src.overlays+='efpants.dmi'
				src.overlays+='efshirt.dmi'
				var/obj/H='hairlong.dmi'
				src.addname()
				H += rgb(100,20,20)
				src.overlays+=H
			var/inncost=50
			var/bedx=29
			var/bedy=18
			var/bedz=3
			verb
				Talk()
					set src in oview(2)
					usr.tutcomplete=1
					usr.showtext="It will cost [inncost] gold to stay at the inn.  Would you like to stay?~"
					usr.talkbox()
					usr.showtext()
					switch(alert(usr,"Stay at the inn?","Inn","Yes","No"))
						if("Yes")
							if(usr!=null)
								if(usr.gold>=10)
									usr.hp=usr.mhp
									usr.mp=usr.mmp
									usr.poisoned=0
									usr.paralyzed=0
									usr.stopped=0
									usr.sight=1
									usr.loc=locate(src.bedx,src.bedy,src.bedz)
									usr.respx=src.bedx
									usr.respy=src.bedy
									usr.respz=src.bedz
									if(usr.savedplayer1!=null)
										usr.savedplayer1:hp=usr.savedplayer1:mhp
										usr.savedplayer1:mp=usr.savedplayer1:mmp
										usr.savedplayer1:poisoned=0
										usr.savedplayer1:paralyzed=0
										usr.savedplayer1:stopped=0
									if(usr.savedplayer2!=null)
										usr.savedplayer2:hp=usr.savedplayer2:mhp
										usr.savedplayer2:mp=usr.savedplayer2:mmp
										usr.savedplayer2:poisoned=0
										usr.savedplayer2:paralyzed=0
										usr.savedplayer2:stopped=0
									if(usr.savedplayer3!=null)
										usr.savedplayer3:hp=usr.savedplayer3:mhp
										usr.savedplayer3:mp=usr.savedplayer3:mmp
										usr.savedplayer3:poisoned=0
										usr.savedplayer3:paralyzed=0
										usr.savedplayer3:stopped=0
									if(usr.savedplayer4!=null)
										usr.savedplayer4:hp=usr.savedplayer4:mhp
										usr.savedplayer4:mp=usr.savedplayer4:mmp
										usr.savedplayer4:poisoned=0
										usr.savedplayer4:paralyzed=0
										usr.savedplayer4:stopped=0
									if(usr.savedplayer5!=null)
										usr.savedplayer5:hp=usr.savedplayer5:mhp
										usr.savedplayer5:mp=usr.savedplayer5:mmp
										usr.savedplayer5:poisoned=0
										usr.savedplayer5:paralyzed=0
										usr.savedplayer5:stopped=0
									if(usr.savedplayer6!=null)
										usr.savedplayer6:hp=usr.savedplayer6:mhp
										usr.savedplayer6:mp=usr.savedplayer6:mmp
										usr.savedplayer6:poisoned=0
										usr.savedplayer6:paralyzed=0
										usr.savedplayer6:stopped=0
									if(usr.savedplayer7!=null)
										usr.savedplayer7:hp=usr.savedplayer7:mhp
										usr.savedplayer7:mp=usr.savedplayer7:mmp
										usr.savedplayer7:poisoned=0
										usr.savedplayer7:paralyzed=0
										usr.savedplayer7:stopped=0
									if(usr.savedplayer8!=null)
										usr.savedplayer8:hp=usr.savedplayer8:mhp
										usr.savedplayer8:mp=usr.savedplayer8:mmp
										usr.savedplayer8:poisoned=0
										usr.savedplayer8:paralyzed=0
										usr.savedplayer8:stopped=0
									usr.gold-=10
									for(var/obj/hud/O in usr.client.screen)
										del O
									sleep(20)
									usr.sight=0
									usr.showtext="Thanks for staying, come again.~"
									usr.talkbox()
									usr.showtext()
								else
									for(var/obj/hud/O in usr.client.screen)
										del O
									usr.showtext="Sorry you dont have enough gold.~"
									usr.talkbox()
									usr.showtext()

		Shoan
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(0,0,100)
				src.overlays+=H
			verb
				Talk()
					set src in oview(1)
					usr.tutcomplete=1
					usr.showtext="Hey kid, you sure youre old enough to be in here?~"
					usr.talkbox()
					usr.showtext()
		//summons
		Magus
			icon='summons.dmi'
			icon_state="maguspoint"
			New()
				src.addname()
		Snowman
			icon='summons.dmi'
			icon_state="snowman"
			New()
				src.addname()
	//weapon sellers
	weaponsellers
		Zalgoth
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='emsword.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(50,25,25)
				src.overlays+=H
			verb
				Shop()
					set src in oview(2)
					usr.shoping=1
					var/obj/I1=new/obj/equipment/shop/Sword
					I1.loc=src
					var/obj/I2=new/obj/equipment/shop/Axe
					I2.loc=src
					var/obj/I3=new/obj/equipment/shop/Bow
					I3.loc=src
					var/obj/I4=new/obj/equipment/shop/Staff
					I4.loc=src
					usr.shopstock=new/list()
					for(var/obj/equipment/shop/O in src)
						usr.shopstock+=O
					usr.contents+=usr.shopstock
		Breth
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='embroadsword.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(50,25,25)
				src.overlays+=H
			verb
				Shop()
					set src in oview(2)
					usr.shoping=1
					var/obj/I1=new/obj/equipment/shop/Broad_Sword
					I1.loc=src
					var/obj/I2=new/obj/equipment/shop/Battle_Axe
					I2.loc=src
					var/obj/I3=new/obj/equipment/shop/Long_Bow
					I3.loc=src
					var/obj/I4=new/obj/equipment/shop/Steel_Staff
					I4.loc=src
					usr.shopstock=new/list()
					for(var/obj/equipment/shop/O in src)
						usr.shopstock+=O
					usr.contents+=usr.shopstock
	//item sellers
	itemsellers
		Mooshie
			icon='femalehuman.dmi'
			New()
				src.overlays+='efpants.dmi'
				src.overlays+='efshirt.dmi'
				var/obj/H='hairlong.dmi'
				src.addname()
				H += rgb(150,150,25)
				src.overlays+=H
			verb
				Shop()
					set src in oview(2)
					usr.shoping=1
					src.contents+=new/obj/equipment/shop/Potion
					src.contents+=new/obj/equipment/shop/HiPotion
					src.contents+=new/obj/equipment/shop/MaxPotion
					src.contents+=new/obj/equipment/shop/Ether
					src.contents+=new/obj/equipment/shop/HiEther
					src.contents+=new/obj/equipment/shop/MaxEther
					src.contents+=new/obj/equipment/shop/Pheonix_Feather
					src.contents+=new/obj/equipment/shop/Pheonix_Tail
					src.contents+=new/obj/equipment/shop/Pheonix
					src.contents+=new/obj/equipment/shop/Remedy
					usr.shopstock=new/list()
					for(var/obj/equipment/shop/O in src)
						usr.shopstock+=O
					usr.contents+=usr.shopstock
				Sell()
					set src in oview(2)
					var/listy=new/list
					listy+=usr.inventory
					var/itemtosell=input("What would you like to sell?","Mooshie") as anything in listy
					switch(alert("Sell [itemtosell] for [round(itemtosell:value/2)] gold?","Mooshie","Yes","No"))
						if("Yes")
							if(itemtosell==null)
								return
							if(itemtosell:suffix==""||itemtosell:suffix==null)
								usr.contents-=itemtosell
								usr.inventory-=itemtosell
								usr.gold+=round(itemtosell:value/2)
								usr<<"[itemtosell] sold for [round(itemtosell:value/2)] gold"
								del itemtosell
							else
								usr<<"You cant sell equiped items!"


	//armor sellers
	armorsellers
		Grath
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emarmor.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(0,0,0)
				src.overlays+=H
			verb
				Shop()
					set src in oview(2)
					usr.shoping=1
					var/obj/I1=new/obj/equipment/shop/Pants
					I1.loc=src
					var/obj/I2=new/obj/equipment/shop/Shirt
					I2.loc=src
					var/obj/I3=new/obj/equipment/shop/Armor
					I3.loc=src
					var/obj/I4=new/obj/equipment/shop/Gloves
					I4.loc=src
					var/obj/I5=new/obj/equipment/shop/Boots
					I5.loc=src
					usr.shopstock=new/list()
					for(var/obj/equipment/shop/O in src)
						usr.shopstock+=O
					usr.contents+=usr.shopstock
		Prat
			icon='malehuman.dmi'
			New()
				src.overlays+='emleggings.dmi'
				src.overlays+='emplatemail.dmi'
				src.overlays+='emgreaves.dmi'
				src.overlays+='emgauntlets.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(0,0,0)
				src.overlays+=H
			verb
				Shop()
					set src in oview(2)
					usr.shoping=1
					var/obj/I1=new/obj/equipment/shop/Leggings
					I1.loc=src
					var/obj/I3=new/obj/equipment/shop/Plate_Mail
					I3.loc=src
					var/obj/I4=new/obj/equipment/shop/Gauntlets
					I4.loc=src
					var/obj/I5=new/obj/equipment/shop/Greaves
					I5.loc=src
					usr.shopstock=new/list()
					for(var/obj/equipment/shop/O in src)
						usr.shopstock+=O
					usr.contents+=usr.shopstock
		Jaun
			icon='malehuman.dmi'
			New()
				src.overlays+='emleggings.dmi'
				src.overlays+='emaulderaunarmor.dmi'
				src.overlays+='emgreaves.dmi'
				src.overlays+='emgauntlets.dmi'
				src.overlays+='emshield.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(0,0,0)
				src.overlays+=H
			verb
				Shop()
					set src in oview(2)
					usr.shoping=1
					src.contents+=new/obj/equipment/shop/Aulderaun_Armor
					src.contents+=new/obj/equipment/shop/Shield
					usr.shopstock=new/list()
					usr.contents+=usr.shopstock
	//other sellers
	others
		Barber
			icon='malehuman.dmi'
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emshirt.dmi'
				src.overlays+='emboots.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				H += rgb(rand(0,255),rand(0,255),rand(0,255))
				src.overlays+=H
			verb
				Cut()
					set src in oview(2)
					switch(input("What kind of style would you like?","Barber")in  list("Bald","Hero","Messy","Long","Cancel"))
						if("Bald")
							usr.hair="Bald"
							usr.overlays-=usr.hairover
							usr.hairover = null
							usr.fixoverlays()
							alert("Alright, You're all set!","Barber")
							return
						if("Hero")
							usr.hair="Hero"
							usr.overlays-=usr.hairover
							var/hairred = input("How much red do you want to put into your hair?","Red","[usr.rhair]") as num
							var/hairgreen = input("How much green do you want to put into your hair?","Green","[usr.ghair]") as num
							var/hairblue = input("How much blue do you want to put into your hair?","Blue","[usr.bhair]") as num
							usr.hairover = 'hairhero.dmi'
							usr.hairover += rgb(hairred,hairgreen,hairblue)
							usr.rhair = hairred
							usr.ghair = hairgreen
							usr.bhair = hairblue
							usr.overlays+=usr.hairover
							usr.fixoverlays()
							alert("Alright, You're all set!","Barber")
							return
						if("Messy")
							usr.hair="Messy"
							usr.overlays-=usr.hairover
							var/hairred = input("How much red do you want to put into your hair?","Red","[usr.rhair]") as num
							var/hairgreen = input("How much green do you want to put into your hair?","Green","[usr.ghair]") as num
							var/hairblue = input("How much blue do you want to put into your hair?","Blue","[usr.bhair]") as num
							usr.hairover = 'hairmessy.dmi'
							usr.hairover += rgb(hairred,hairgreen,hairblue)
							usr.rhair = hairred
							usr.ghair = hairgreen
							usr.bhair = hairblue
							usr.overlays+=usr.hairover
							usr.fixoverlays()
							alert("Alright, You're all set!","Barber")
							return
						if("Long")
							usr.hair="Long"
							usr.overlays-=usr.hairover
							var/hairred = input("How much Red dye?","Red","[usr.rhair]") as num
							var/hairgreen = input("How much Green dye?","Green","[usr.ghair]") as num
							var/hairblue = input("How much Blue dye?","Blue","[usr.bhair]") as num
							usr.hairover = 'hairlong.dmi'
							usr.hairover += rgb(hairred,hairgreen,hairblue)
							usr.rhair = hairred
							usr.ghair = hairgreen
							usr.bhair = hairblue
							usr.overlays+=usr.hairover
							usr.fixoverlays()
							alert("Alright, You're all set!","Barber")
							return
						if("Cancel")
							return
		Passport_Merchant
			icon='malehuman.dmi'
			var/dock="Zydoc"
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emplatemail.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='emgloves.dmi'
				var/obj/H='hairhero.dmi'
				src.addname()
				src.overlays+=H
				src.passports+="Arctica"
				src.passports+="Desert"
				src.passports+="Forest"
				src.passports+="Cancel"
			verb
				Buy_Passport()
					set src in oview(2)
					if("Aulderaun" in usr.passports)
						var/destination=input("Where ya headed?","Passport Merchant") as anything in src.passports
						if(destination=="Cancel")
							return
						if(destination in usr.passports)
							usr<<"You already have this passport"
							return
						else
							if(usr.gold>=500)
								usr.passports+=destination
								usr.gold-=500
								alert("Thanks for the business, Just show that Passport to the Captain over there.","Passport Merchant")
							else
								usr<<"Sorry, You need 500 gold for that."

		Ship_Captain
			icon='malehuman.dmi'
			var/dock="Dregar"
			New()
				src.overlays+='empants.dmi'
				src.overlays+='emarmor.dmi'
				src.overlays+='emboots.dmi'
				src.overlays+='emgloves.dmi'
				var/obj/H='hairmessy.dmi'
				src.addname()
				src.overlays+=H
			verb
				Travel()
					set src in oview(2)
					if("Aulderaun" in usr.passports)
						if(usr.party==1)
							alert("You'll hafta leave your party if you wanna travel with me.","Ship Captain")
							return
						var/destination=input("Where ya headed?","Ship Captain") as anything in usr.passports
						if(destination==src.dock)
							alert("We're already here.","Ship Captain")
							return
						if(destination=="Aulderaun")
							if(src.dock=="Dregar")
								usr.dregartoauld()
								return
						if(destination=="Xelion")
							if(src.dock=="Zydoc")
								usr.zytoxel()
								return
						if(destination=="Zydoc")
							if(src.dock=="Xelion")
								usr.xeltozy()
								return
							else
								usr.tozydoc()
								return
						if(destination=="Desert")
							usr.todesert()
							return
						if(destination=="Forest")
							usr.toforest()
							return
						if(destination=="Arctica")
							usr.toarctica()
							return
						alert("Sorry, Our ships cant travel that far.  You'll have to try from another port.","Ship Captain")
						return
					else
						alert("Hmm... doesnt look like you have any PassPorts, Come back when ya get some","Ship Captain")
//boat routes
//ship routes
obj/boat
	icon='extra.dmi'
	icon_state="boat"

mob
	proc
		todesert()
			src.loc=locate(64,17,4)
			src.safe=0
		toforest()
			src.loc=locate(20,59,4)
			src.safe=0
		toarctica()
			src.loc=locate(66,88,4)
			src.safe=0
		tozydoc()
			src.loc=locate(44,57,4)
			src.safe=0
mob
	proc
		dregartoauld()
			usr.movable=1
			usr.safe=1
			usr.dir=SOUTH
			var/obj/N=new/obj/boat
			N.loc=locate(90,48,4)
			usr.client.eye=N
			N.dir=EAST
			sleep(10)
			var/counter=0
			right
			N.dir=EAST
			N.x+=1
			counter+=1
			sleep(4)
			if(counter<4)
				goto right
			counter=0
			up
			N.dir=NORTH
			N.y+=1
			counter+=1
			sleep(4)
			if(counter<26)
				goto up
			counter=0
			left
			N.dir=WEST
			N.x-=1
			counter+=1
			sleep(4)
			if(counter<24)
				goto left
			counter=0
			down
			N.dir=SOUTH
			N.y-=1
			counter+=1
			sleep(4)
			if(counter<14)
				goto down
			sleep(10)
			usr.loc=N.loc
			usr.client.eye=usr
			sleep(5)
			usr.dir=WEST
			usr.x-=1
			sleep(5)
			usr.dir=SOUTH
			usr.y-=1
			sleep(5)
			usr.y-=1
			usr.movable=0
			usr.safe=0
			del N


mob
	proc
		zytoxel()
			usr.movable=1
			usr.safe=1
			usr.dir=SOUTH
			var/obj/N=new/obj/boat
			N.loc=locate(42,56,4)
			usr.client.eye=N
			N.dir=WEST
			sleep(10)
			var/counter=0
			right
			N.dir=WEST
			N.x-=1
			counter+=1
			sleep(4)
			if(counter<7)
				goto right
			counter=0
			up
			N.dir=SOUTH
			N.y-=1
			counter+=1
			sleep(4)
			if(counter<16)
				goto up
			counter=0
			left
			N.dir=WEST
			N.x-=1
			counter+=1
			sleep(4)
			if(counter<23)
				goto left
			counter=0
			down
			N.dir=SOUTH
			N.y-=1
			counter+=1
			sleep(4)
			if(counter<9)
				goto down
			sleep(10)
			usr.loc=N.loc
			usr.client.eye=usr
			sleep(5)
			usr.dir=EAST
			usr.x+=1
			sleep(5)
			usr.dir=SOUTH
			sleep(5)
			usr.movable=0
			del N

mob
	proc
		xeltozy()
			usr.safe=1
			usr.movable=1
			usr.dir=SOUTH
			var/obj/N=new/obj/boat
			N.loc=locate(12,31,4)
			usr.client.eye=N
			N.dir=EAST
			sleep(10)
			var/counter=0
			right
			N.dir=NORTH
			N.y+=1
			counter+=1
			sleep(4)
			if(counter<9)
				goto right
			counter=0
			up
			N.dir=EAST
			N.x+=1
			counter+=1
			sleep(4)
			if(counter<23)
				goto up
			counter=0
			left
			N.dir=NORTH
			N.y+=1
			counter+=1
			sleep(4)
			if(counter<16)
				goto left
			counter=0
			down
			N.dir=EAST
			N.x+=1
			counter+=1
			sleep(4)
			if(counter<7)
				goto down
			sleep(10)
			usr.loc=N.loc
			usr.client.eye=usr
			sleep(5)
			usr.dir=NORTH
			usr.y+=1
			sleep(5)
			usr.dir=SOUTH
			sleep(5)
			usr.movable=0
			del N