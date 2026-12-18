obj/equipment
	verb
		Examine()
			set src in oview(1)
			if(usr.talking==0)
				usr.showtext=src.info
				usr.talkbox()
				usr.showtext()
obj/equipment
	verb
		Check()
			if(usr.talking==0)
				usr.showtext=src.info
				usr.talkbox()
				usr.showtext()
obj/examinable
	verb
		Check()
			if(usr.talking==0)
				usr.showtext=src.info
				usr.talkbox()
				usr.showtext()
//items
obj/examinable/item
	verb
		Get()
			set src in oview(0)
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			Move(usr)
	verb
		Drop()
			usr.inventory-=src
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
	potions
		var/divider=1
		Potion
			icon='extra.dmi'
			icon_state="potion"
			info="A red Potion, Recovers 1/4th HP~"
			divider=4
			value=25
		HiPotion
			icon='extra.dmi'
			icon_state="hipotion"
			info="A red Potion, Recovers 1/2 HP~"
			divider=2
			value=50
		MaxPotion
			icon='extra.dmi'
			icon_state="maxpotion"
			info="A red Potion, Recovers all HP~"
			divider=1
			value=100
		verb/Use()
			heresthespot
			if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
				usr.turn=0
				var/moblist=new/list()
				for(var/mob/M in view())
					if(M.chartype!="Monster")
						moblist+=M
				gettarget
				var/target=input("Select target for [src]","[src] Target")as null|anything in moblist
				if(target==null)
					goto gettarget
				view()<<"[usr] uses their [src] on [target]"
				usr.healshow=round(usr.mhp/src.divider)
				if(target:hp<=0)
					usr.healshow=0
				target:hp+=usr.healshow
				if(target:hp>target:mhp)
					target:hp=target:mhp
				target:healshow()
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
				usr.inventory-=src
				del(src)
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
					usr<<"You can only Use Items during battle if it is your turn!"

	ethers
		var/divider=1
		Ether
			icon='extra.dmi'
			icon_state="ether"
			info="A blue potion, Recovers 1/4th MP~"
			divider=4
			value=25
		HiEther
			icon='extra.dmi'
			icon_state="hiether"
			info="A blue potion, Recovers 1/2 MP~"
			divider=2
			value=50
		MaxEther
			icon='extra.dmi'
			icon_state="maxether"
			info="A blue potion, Recovers all MP~"
			divider=1
			value=100
		verb/Use()
			heresthespot
			if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
				usr.turn=0
				var/moblist=new/list()
				for(var/mob/M in view())
					if(M.chartype!="Monster")
						moblist+=M
				gettarget
				var/target=input("Select target for [src]","[src] Target")as null|anything in moblist
				if(target==null)
					goto gettarget
				view()<<"[usr] uses their [src] on [target]"
				usr.healshow=round(usr.mmp/src.divider)
				target:mp+=usr.healshow
				if(target:mp>target:mmp)
					target:mp=target:mmp
				target:healshow()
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
				usr.inventory-=src
				del(src)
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
					usr<<"You can only Use Items during battle if it is your turn!"

	pheonixs
		var/divider
		Pheonix_Feather
			icon='extra.dmi'
			icon_state="pheonixfeather"
			info="The feather of a Pheonix, Revives and Recovers 1/4th HP~"
			value=50
			divider=4
		Pheonix_Tail
			icon='extra.dmi'
			icon_state="pheonixtail"
			info="The tail of a Pheonix, Revives and Recovers 1/2 HP~"
			value=100
			divider=2
		Pheonix
			icon='extra.dmi'
			icon_state="pheonix"
			info="A Pheonix, Revives and Recovers all HP~"
			value=200
			divider=1
		verb/Use()
			heresthespot
			if(usr.z!=2||(usr.turn==1&&usr.cancast==1))
				usr.turn=0
				var/moblist=new/list()
				for(var/mob/M in view())
					if(M.chartype!="Monster")
						moblist+=M
				gettarget
				var/target=input("Select target for [src]","[src] Target")as null|anything in moblist
				if(target==null)
					goto gettarget
				view()<<"[usr] uses their [src] on [target]"
				usr.healshow=round(usr.mhp/src.divider)
				target:hp+=usr.healshow
				if(target:hp>target:mhp)
					target:hp=target:mhp
				target:healshow()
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
				usr.inventory-=src
				del(src)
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
					usr<<"You can only Use Items during battle if it is your turn!"

	Remedy
		icon='extra.dmi'
		icon_state="remedy"
		info="A green potion, Removes Status Effects.~"
		value=50
		verb
			Use()
				var/moblist=new/list()
				for(var/mob/M in view())
					if(M.chartype!="Monster")
						moblist+=M
				gettarget
				var/target=input("Select target for [src]","[src] Target")as null|anything in moblist
				if(target==null)
					goto gettarget
				target:poisoned=0
				target:paralyzed=0
				target:stopped=0
				view()<<"[usr] uses their [src] on [target]"
				view()<<sound('battlestart.wav')
				usr.inventory-=src
				del(src)

//pants
obj/equipment/pants
	layer=pantslayer
	Pants
		icon='empants.dmi'
		micon='empants.dmi'
		ficon='efpants.dmi'
		value=5
		defup=5
		levelrequired=1
		info="Basic Pants, Defense plus 5~"
	Leggings
		icon='emleggings.dmi'
		micon='emleggings.dmi'
		ficon='efpants.dmi'
		value=1000
		defup=15
		levelrequired=5
		info="Basic Leggings, Defense plus 15~"
	verb
		Equip()
			if(usr.level>=levelrequired)
				if(usr.pants==null)
					if(src.suffix==""||src.suffix==null)
						src.suffix="Equiped"
						if(usr.sex=="Female")
							src.icon=src.ficon
						else
							src.icon=src.micon
						usr.pants=src
						usr.pantsoverlay=src.icon
						if(usr.race=="Gauld")
							usr.pantsoverlay=null
						usr.overlays += usr.pantsoverlay
						view()<<"[usr] equips their [src]"
						usr.str+=src.strup
						usr.def+=src.defup
						usr.dex+=src.dexup
						usr.agi+=src.agiup
						usr.mgc+=src.mgcup
						usr.mgcdef+=src.mgcdefup
						usr.mstr+=src.strup
						usr.mdef+=src.defup
						usr.mdex+=src.dexup
						usr.magi+=src.agiup
						usr.mmgc+=src.mgcup
						usr.mmgcdef+=src.mgcdefup
						usr.fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"You already have pants equiped."
					return
			else
				usr<<"You need to be level [src.levelrequired] to equip this!"
		Unequip()
			if(usr.pants==src)
				usr.pants=null
				usr.overlays-=usr.pantsoverlay
				usr.pantsoverlay=null
				view()<<"[usr] unequips their [src]"
				usr.str-=src.strup
				usr.def-=src.defup
				usr.dex-=src.dexup
				usr.agi-=src.agiup
				usr.mgc-=src.mgcup
				usr.mgcdef-=src.mgcdefup
				usr.mstr-=src.strup
				usr.mdef-=src.defup
				usr.mdex-=src.dexup
				usr.magi-=src.agiup
				usr.mmgc-=src.mgcup
				usr.mmgcdef-=src.mgcdefup
				src.suffix=""
				return
			else
				usr<<"You don't have this equiped."
		EoP()
			usr.listpartnerse(src)
		UEoP()
			usr.listpartnersu(src)
	verb
		Get()
			set src in oview(0)
			src.icon=micon
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			src.loc=usr
	verb
		Drop()
			if(usr.pants==src||usr.partner:pants==src)
				usr<<"You must Unequip this item before droping it."
				return
			if(usr.z==2||usr.z==8)
				usr<<"You cant drop items here!"
				return
			else
				usr.inventory-=src
				Move(usr.loc)
				src.layer=OBJ_LAYER
				view()<<"[usr] drops their [src]"
//armor
obj/equipment/armor
	layer=armorlayer
	Shirt
		icon='emshirt.dmi'
		micon='emshirt.dmi'
		ficon='efshirt.dmi'
		value=5
		defup=5
		levelrequired=1
		info="Basic Shirt, Defense plus 5~"
	Armor
		icon='emarmor.dmi'
		micon='emarmor.dmi'
		ficon='emarmor.dmi'
		value=500
		defup=10
		levelrequired=1
		info="Basic Armor, Defense plus 10~"
	Plate_Mail
		icon='emplatemail.dmi'
		micon='emplatemail.dmi'
		ficon='emplatemail.dmi'
		value=1000
		defup=15
		levelrequired=5
		info="Basic Plate Mail, Defense plus 15~"
	Aulderaun_Armor
		icon='emaulderaunarmor.dmi'
		micon='emaulderaunarmor.dmi'
		ficon='emaulderaunarmor.dmi'
		value=2000
		defup=10
		levelrequired=15
		info="The armor worn by the Aulderaun Gaurds, Defense plus 20~"
	verb
		Equip()
			if(usr.level>=src.levelrequired)
				if(usr.armor==null)
					if(src.suffix==""||src.suffix==null)
						src.suffix="Equiped"
						if(usr.sex=="Female")
							src.icon=src.ficon
						else
							src.icon=src.micon
						usr.armor=src
						usr.armoroverlay=src.icon
						if(usr.race=="Gauld")
							usr.armoroverlay=null
						usr.overlays += usr.armoroverlay
						view()<<"[usr] equips their [src]"
						usr.overlays-=usr.hairover
						usr.overlays+=usr.hairover
						usr.str+=src.strup
						usr.def+=src.defup
						usr.dex+=src.dexup
						usr.agi+=src.agiup
						usr.mgc+=src.mgcup
						usr.mgcdef+=src.mgcdefup
						usr.mstr+=src.strup
						usr.mdef+=src.defup
						usr.mdex+=src.dexup
						usr.magi+=src.agiup
						usr.mmgc+=src.mgcup
						usr.mmgcdef+=src.mgcdefup
						usr.fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"You already have armor equiped."
					return
			else
				usr<<"You need to be level [src.levelrequired] to equip this!"
		Unequip()
			if(usr.armor==src)
				usr.armor=null
				usr.overlays-=usr.armoroverlay
				usr.armoroverlay=null
				view()<<"[usr] unequips their [src]"
				usr.str-=src.strup
				usr.def-=src.defup
				usr.dex-=src.dexup
				usr.agi-=src.agiup
				usr.mgc-=src.mgcup
				usr.mgcdef-=src.mgcdefup
				usr.mstr-=src.strup
				usr.mdef-=src.defup
				usr.mdex-=src.dexup
				usr.magi-=src.agiup
				usr.mmgc-=src.mgcup
				usr.mmgcdef-=src.mgcdefup
				src.suffix=""
				return
			else
				usr<<"You don't have this equiped."
		EoP()
			usr.listpartnerse(src)
		UEoP()
			usr.listpartnersu(src)
	verb
		Get()
			set src in oview(0)
			src.icon=micon
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			src.loc=usr
	verb
		Drop()
			if(usr.armor==src||usr.partner:armor==src)
				usr<<"You must Unequip this item before droping it."
				return
			if(usr.z==2||usr.z==8)
				usr<<"You cant drop items here!"
				return
			else
				usr.inventory-=src
				Move(usr.loc)
				src.layer=OBJ_LAYER
				view()<<"[usr] drops their [src]"

//weapons
obj/equipment/weapons
	layer=weaponlayer
	Sword
		icon='emsword.dmi'
		micon='emsword.dmi'
		ficon='emsword.dmi'
		value=500
		strup=5
		levelrequired=1
		weapontype="Slash"
		info="Basic Sword, Attack plus 5~"
	Broad_Sword
		icon='embroadsword.dmi'
		micon='embroadsword.dmi'
		ficon='embroadsword.dmi'
		value=1000
		strup=10
		levelrequired=5
		weapontype="Slash"
		info="A Broad Sword, Attack plus 10~"
	Axe
		icon='emaxe.dmi'
		micon='emaxe.dmi'
		ficon='emaxe.dmi'
		value=500
		strup=5
		levelrequired=1
		weapontype="Chop"
		info="Basic Axe, Attack plus 5~"
	Battle_Axe
		icon='embattleaxe.dmi'
		micon='embattleaxe.dmi'
		ficon='embattleaxe.dmi'
		value=1000
		strup=10
		levelrequired=5
		weapontype="Chop"
		info="An Axe designed for Battle, Attack plus 10~"
	Bow
		icon='embow.dmi'
		micon='embow.dmi'
		ficon='embow.dmi'
		value=500
		strup=5
		levelrequired=1
		weapontype="Shoot"
		info="Basic Bow, Attack plus 5~"
	Long_Bow
		icon='emlongbow.dmi'
		micon='emlongbow.dmi'
		ficon='emlongbow.dmi'
		value=1000
		strup=10
		levelrequired=5
		weapontype="Shoot"
		info="The length of this Bow gives it added   Attack, Attack plus 10~"
	Staff
		icon='emstaff.dmi'
		micon='emstaff.dmi'
		ficon='emstaff.dmi'
		value=500
		strup=5
		levelrequired=1
		weapontype="Smash"
		info="Basic Staff, Attack plus 5~"
	Steel_Staff
		icon='emsteelstaff.dmi'
		micon='emsteelstaff.dmi'
		ficon='emsteelstaff.dmi'
		value=1000
		strup=10
		levelrequired=5
		weapontype="Smash"
		info="A Staff forged of Steel, Attack plus 10~"
	Claws
		icon='emclaws.dmi'
		micon='emclaws.dmi'
		ficon='emclaws.dmi'
		value=500
		strup=5
		levelrequired=1
		weapontype="Claw"
		info="Basic Claws, Attack plus 5~"
	verb
		Equip()
			if(usr.level>=src.levelrequired)
				if(usr.weapon==null)
					if(src.suffix==""||src.suffix==null)
						src.suffix="Equiped"
						if(usr.sex=="Female")
							src.icon=src.ficon
						else
							src.icon=src.micon
						usr.weapon=src
						usr.weaponoverlay=src.icon
						if(usr.race=="Gauld")
							usr.weaponoverlay=null
						usr.overlays += usr.weaponoverlay
						usr.weapontype=src.weapontype
						view()<<"[usr] equips their [src]"
						usr.str+=src.strup
						usr.def+=src.defup
						usr.dex+=src.dexup
						usr.agi+=src.agiup
						usr.mgc+=src.mgcup
						usr.mgcdef+=src.mgcdefup
						usr.mstr+=src.strup
						usr.mdef+=src.defup
						usr.mdex+=src.dexup
						usr.magi+=src.agiup
						usr.mmgc+=src.mgcup
						usr.mmgcdef+=src.mgcdefup
						usr.fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"You already have a weapon equiped."
					return
			else
				usr<<"You need to be level [src.levelrequired] to equip this!"
		Unequip()
			if(usr.weapon==src)
				usr.weapon=null
				usr.overlays-=usr.weaponoverlay
				usr.weaponoverlay=null
				usr.weapontype=null
				view()<<"[usr] unequips their [src]"
				usr.str-=src.strup
				usr.def-=src.defup
				usr.dex-=src.dexup
				usr.agi-=src.agiup
				usr.mgc-=src.mgcup
				usr.mgcdef-=src.mgcdefup
				usr.mstr-=src.strup
				usr.mdef-=src.defup
				usr.mdex-=src.dexup
				usr.magi-=src.agiup
				usr.mmgc-=src.mgcup
				usr.mmgcdef-=src.mgcdefup
				src.suffix=""
				return
			else
				usr<<"You don't have this equiped."
		EoP()
			usr.listpartnerse(src)
		UEoP()
			usr.listpartnersu(src)
	verb
		Get()
			set src in oview(0)
			src.icon=micon
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			src.loc=usr
	verb
		Drop()
			if(usr.weapon==src||usr.partner:weapon==src)
				usr<<"You must Unequip this item before droping it."
				return
			if(usr.z==2||usr.z==8)
				usr<<"You cant drop items here!"
				return
			else
				usr.inventory-=src
				Move(usr.loc)
				src.layer=OBJ_LAYER
				view()<<"[usr] drops their [src]"


//hands
obj/equipment/hands
	layer=handslayer
	Gloves
		icon='emgloves.dmi'
		micon='emgloves.dmi'
		ficon='emgloves.dmi'
		value=250
		defup=3
		levelrequired=1
		info="Basic Gloves, Defense plus 3~"
	Gauntlets
		icon='emgauntlets.dmi'
		micon='emgauntlets.dmi'
		ficon='emgauntlets.dmi'
		value=500
		defup=6
		levelrequired=5
		info="Basic Gauntlets, Defense plus 6~"
	verb
		Equip()
			if(usr.level>=src.levelrequired)
				if(usr.hands==null)
					if(src.suffix==""||src.suffix==null)
						src.suffix="Equiped"
						if(usr.sex=="Female")
							src.icon=src.ficon
						else
							src.icon=src.micon
						usr.hands=src
						usr.handsoverlay=src.icon
						if(usr.race=="Gauld")
							usr.handsoverlay=null
						usr.overlays += usr.handsoverlay
						view()<<"[usr] equips their [src]"
						usr.str+=src.strup
						usr.def+=src.defup
						usr.dex+=src.dexup
						usr.agi+=src.agiup
						usr.mgc+=src.mgcup
						usr.mgcdef+=src.mgcdefup
						usr.mstr+=src.strup
						usr.mdef+=src.defup
						usr.mdex+=src.dexup
						usr.magi+=src.agiup
						usr.mmgc+=src.mgcup
						usr.mmgcdef+=src.mgcdefup
						usr.fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"You already have something equiped on your hands."
					return
			else
				usr<<"You need to be level [src.levelrequired] to equip this!"
		Unequip()
			if(usr.hands==src)
				usr.hands=null
				usr.overlays-=usr.handsoverlay
				usr.handsoverlay=null
				view()<<"[usr] unequips their [src]"
				usr.str-=src.strup
				usr.def-=src.defup
				usr.dex-=src.dexup
				usr.agi-=src.agiup
				usr.mgc-=src.mgcup
				usr.mgcdef-=src.mgcdefup
				usr.mstr-=src.strup
				usr.mdef-=src.defup
				usr.mdex-=src.dexup
				usr.magi-=src.agiup
				usr.mmgc-=src.mgcup
				usr.mmgcdef-=src.mgcdefup
				src.suffix=""
				return
			else
				usr<<"You don't have this equiped."
		EoP()
			usr.listpartnerse(src)
		UEoP()
			usr.listpartnersu(src)
	verb
		Get()
			set src in oview(0)
			src.icon=micon
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			src.loc=usr
	verb
		Drop()
			if(usr.hands==src||usr.partner:hands==src)
				usr<<"You must Unequip this item before droping it."
				return
			if(usr.z==2||usr.z==8)
				usr<<"You cant drop items here!"
				return
			else
				usr.inventory-=src
				Move(usr.loc)
				src.layer=OBJ_LAYER
				view()<<"[usr] drops their [src]"
//feet
obj/equipment/feet
	layer=feetlayer
	Boots
		icon='emboots.dmi'
		micon='emboots.dmi'
		ficon='emboots.dmi'
		value=250
		defup=3
		levelrequired=1
		info="Basic Boots, Defense plus 3~"
	Greaves
		icon='emgreaves.dmi'
		micon='emgreaves.dmi'
		ficon='emgreaves.dmi'
		value=500
		defup=6
		levelrequired=5
		info="Basic Greaves, Defense plus 6~"
	verb
		Equip()
			if(usr.level>=src.levelrequired)
				if(usr.feet==null)
					if(src.suffix==""||src.suffix==null)
						src.suffix="Equiped"
						if(usr.sex=="Female")
							src.icon=src.ficon
						else
							src.icon=src.micon
						usr.feet=src
						usr.feetoverlay=src.icon
						if(usr.race=="Gauld")
							usr.feetoverlay=null
						usr.overlays += usr.feetoverlay
						view()<<"[usr] equips their [src]"
						usr.str+=src.strup
						usr.def+=src.defup
						usr.dex+=src.dexup
						usr.agi+=src.agiup
						usr.mgc+=src.mgcup
						usr.mgcdef+=src.mgcdefup
						usr.mstr+=src.strup
						usr.mdef+=src.defup
						usr.mdex+=src.dexup
						usr.magi+=src.agiup
						usr.mmgc+=src.mgcup
						usr.mmgcdef+=src.mgcdefup
						usr.fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"You already have something equiped on your feet."
					return
			else
				usr<<"You need to be level [src.levelrequired] to equip this!"
		Unequip()
			if(usr.feet==src)
				usr.feet=null
				usr.overlays-=usr.feetoverlay
				usr.feetoverlay=null
				view()<<"[usr] unequips their [src]"
				usr.str-=src.strup
				usr.def-=src.defup
				usr.dex-=src.dexup
				usr.agi-=src.agiup
				usr.mgc-=src.mgcup
				usr.mgcdef-=src.mgcdefup
				usr.mstr-=src.strup
				usr.mdef-=src.defup
				usr.mdex-=src.dexup
				usr.magi-=src.agiup
				usr.mmgc-=src.mgcup
				usr.mmgcdef-=src.mgcdefup
				src.suffix=""
				return
			else
				usr<<"You don't have this equiped."
		EoP()
			usr.listpartnerse(src)
		UEoP()
			usr.listpartnersu(src)
	verb
		Get()
			set src in oview(0)
			src.icon=micon
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			src.loc=usr
	verb
		Drop()
			if(usr.feet==src||usr.partner:feet==src)
				usr<<"You must Unequip this item before droping it."
				return
			if(usr.z==2||usr.z==8)
				usr<<"You cant drop items here!"
				return
			else
				usr.inventory-=src
				Move(usr.loc)
				src.layer=OBJ_LAYER
				view()<<"[usr] drops their [src]"


//shields
obj/equipment/Shields
	layer=shieldlayer
	Shield
		icon='emshield.dmi'
		micon='emshield.dmi'
		ficon='emshield.dmi'
		value=750
		defup=5
		levelrequired=1
		info="Basic Round Shield, Defense plus 5~"
	verb
		Equip()
			if(usr.level>=src.levelrequired)
				if(usr.shield==null)
					if(src.suffix==""||src.suffix==null)
						src.suffix="Equiped"
						if(usr.sex=="Female")
							src.icon=src.ficon
						else
							src.icon=src.micon
						usr.shield=src
						usr.shieldoverlay=src.icon
						if(usr.race=="Gauld")
							usr.shieldoverlay=null
						usr.overlays += usr.shieldoverlay
						view()<<"[usr] equips their [src]"
						usr.str+=src.strup
						usr.def+=src.defup
						usr.dex+=src.dexup
						usr.agi+=src.agiup
						usr.mgc+=src.mgcup
						usr.mgcdef+=src.mgcdefup
						usr.mstr+=src.strup
						usr.mdef+=src.defup
						usr.mdex+=src.dexup
						usr.magi+=src.agiup
						usr.mmgc+=src.mgcup
						usr.mmgcdef+=src.mgcdefup
						usr.fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"You already have something equiped as your shield."
					return
			else
				usr<<"You need to be level [src.levelrequired] to equip this!"
		Unequip()
			if(usr.shield==src)
				usr.shield=null
				usr.overlays-=usr.shieldoverlay
				usr.shieldoverlay=null
				view()<<"[usr] unequips their [src]"
				usr.str-=src.strup
				usr.def-=src.defup
				usr.dex-=src.dexup
				usr.agi-=src.agiup
				usr.mgc-=src.mgcup
				usr.mgcdef-=src.mgcdefup
				usr.mstr-=src.strup
				usr.mdef-=src.defup
				usr.mdex-=src.dexup
				usr.magi-=src.agiup
				usr.mmgc-=src.mgcup
				usr.mmgcdef-=src.mgcdefup
				src.suffix=""
				return
			else
				usr<<"You don't have this equiped."
		EoP()
			usr.listpartnerse(src)
		UEoP()
			usr.listpartnersu(src)
	verb
		Get()
			set src in oview(0)
			src.icon=micon
			view()<<"[usr] picks up the [src]"
			usr.inventory+=src
			src.loc=usr
	verb
		Drop()
			if(usr.shield==src||usr.partner:shield==src)
				usr<<"You must Unequip this item before droping it."
				return
			if(usr.z==2||usr.z==8)
				usr<<"You cant drop items here!"
				return
			else
				usr.inventory-=src
				Move(usr.loc)
				src.layer=OBJ_LAYER
				view()<<"[usr] drops their [src]"

//accessories
obj
	wings
		icon='mdwings.dmi'
		layer=toplayer
	tail
		icon='fptail.dmi'
		layer=toplayer
	spellover
		icon='spellovers.dmi'
		density=0
		layer=11
	castenergy
		icon='castenergy.dmi'
		density=0
		layer=11

//shop
obj/equipment/price
	icon='extra.dmi'
	icon_state="$"
	name="Item"
	suffix="Price"
obj/equipment/shop
	New()
		src.suffix="[src.value] gold"
	//pants
	Pants
		icon='empants.dmi'
		value=50
		info="Basic Pants, Defense plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/pants/Pants
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Leggings
		icon='emleggings.dmi'
		value=1000
		info="Basic Leggings, Defense plus 20~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/pants/Leggings
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	//armor
	Shirt
		icon='emshirt.dmi'
		value=50
		info="Basic Shirt, Defense plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/armor/Shirt
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Armor
		icon='emarmor.dmi'
		value=500
		info="Basic Armor, Defense plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/armor/Armor
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Plate_Mail
		icon='emplatemail.dmi'
		value=1000
		info="Basic Plate Mail, Defense plus 20~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/armor/Plate_Mail
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Aulderaun_Armor
		icon='emaulderaunarmor.dmi'
		value=2000
		info="Armor worn by the Aulderaun Gaurds, Defense plus 30~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/armor/Aulderaun_Armor
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	//shields
	Shield
		icon='emshield.dmi'
		value=1500
		info="Basic Round Shield, Defense plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/Shields/Shield
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	//hands
	Gloves
		icon='emgloves.dmi'
		value=250
		info="Basic Gloves, Defense plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/hands/Gloves
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Gauntlets
		icon='emgauntlets.dmi'
		value=500
		info="Basic Gauntlets, Defense plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/hands/Gauntlets
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	//feet
	Boots
		icon='emboots.dmi'
		value=250
		info="Basic Boots, Defense plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/feet/Boots
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Greaves
		icon='emgreaves.dmi'
		value=500
		info="Basic Greaves, Defense plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/feet/Greaves
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	//weapons
	Sword
		icon='emsword.dmi'
		icon_state="dead"
		value=500
		info="Basic Sword, Attack plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Sword
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Broad_Sword
		icon='embroadsword.dmi'
		icon_state="dead"
		value=1000
		info="Basic Broad Sword, Attack plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Broad_Sword
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Axe
		icon='emaxe.dmi'
		icon_state="dead"
		value=500
		info="Basic Axe, Attack plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Axe
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Battle_Axe
		icon='embattleaxe.dmi'
		icon_state="dead"
		value=1000
		info="An Axe designed for Battle, Attack plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Battle_Axe
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Bow
		icon='embow.dmi'
		icon_state="dead"
		value=500
		info="Basic Bow, Attack plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Bow
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Long_Bow
		icon='emlongbow.dmi'
		icon_state="dead"
		value=1000
		info="The length of this Bow gives it added   Attack, Attack plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Long_Bow
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Staff
		icon='emstaff.dmi'
		icon_state="dead"
		value=500
		info="Basic Staff, Attack plus 5~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Staff
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Steel_Staff
		icon='emsteelstaff.dmi'
		icon_state="dead"
		value=1000
		info="A Staff forged of Steel, Attack plus 10~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/equipment/weapons/Steel_Staff
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	//items
	Pheonix_Feather
		icon='extra.dmi'
		icon_state="pheonixfeather"
		value=50
		info="The feather of a Pheonix, Revives and Recovers 1/4th HP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/pheonixs/Pheonix_Feather
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Pheonix_Tail
		icon='extra.dmi'
		icon_state="pheonixtail"
		value=100
		info="The tail of a Pheonix, Revives and Recovers 1/2 HP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/pheonixs/Pheonix_Tail
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Pheonix
		icon='extra.dmi'
		icon_state="pheonix"
		value=200
		info="A Pheonix, Revives and Recovers all HP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/pheonixs/Pheonix
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Remedy
		icon='extra.dmi'
		icon_state="potion"
		value=50
		info="A green potion, Removes Status Effects~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/Remedy
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Potion
		icon='extra.dmi'
		icon_state="potion"
		value=25
		info="A red potion, Recovers 1/4th HP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/potions/Potion
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	HiPotion
		icon='extra.dmi'
		icon_state="hipotion"
		value=50
		info="A red potion, Recovers 1/2 HP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/potions/HiPotion
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	MaxPotion
		icon='extra.dmi'
		icon_state="maxpotion"
		value=100
		info="A red potion, Recovers all HP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/potions/MaxPotion
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	Ether
		icon='extra.dmi'
		icon_state="ether"
		value=25
		info="A blue potion, Recovers 1/4th MP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/ethers/Ether
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	HiEther
		icon='extra.dmi'
		icon_state="hiether"
		value=50
		info="A blue potion, Recovers 1/2 MP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/ethers/HiEther
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
	MaxEther
		icon='extra.dmi'
		icon_state="maxether"
		value=100
		info="A blue potion, Recovers all MP~"
		verb
			Buy()
				if(usr.gold>=src.value)
					usr.gold-=src.value
					var/obj/O=new/obj/examinable/item/ethers/MaxEther
					usr.inventory+=O
					O.loc=usr
					usr<<"[src] purchased"
				else
					usr<<"You dont have enough gold!"
