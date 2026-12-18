mob
	proc
		listpartnerse(obj/O)
			var/plist=new/list()
			if(usr.savedplayer1!=null)
				plist+=usr.savedplayer1
			if(usr.savedplayer2!=null)
				plist+=usr.savedplayer2
			if(usr.savedplayer3!=null)
				plist+=usr.savedplayer3
			if(usr.savedplayer4!=null)
				plist+=usr.savedplayer4
			if(usr.savedplayer5!=null)
				plist+=usr.savedplayer5
			if(usr.savedplayer6!=null)
				plist+=usr.savedplayer6
			if(usr.savedplayer7!=null)
				plist+=usr.savedplayer7
			if(usr.savedplayer8!=null)
				plist+=usr.savedplayer8
			var/mob/M=input("Equip On Who?","EoP")as anything in plist
			if(O.layer==pantslayer)
				usr.pantsEoP(M,O)
				return
			if(O.layer==armorlayer)
				usr.armorEoP(M,O)
				return
			if(O.layer==handslayer)
				usr.handsEoP(M,O)
				return
			if(O.layer==feetlayer)
				usr.feetEoP(M,O)
				return
			if(O.layer==shieldlayer)
				usr.shieldEoP(M,O)
				return
			else
				usr.weaponEoP(M,O)
				return

		listpartnersu(obj/O)
			var/plist=new/list()
			if(usr.savedplayer1!=null)
				plist+=usr.savedplayer1
			if(usr.savedplayer2!=null)
				plist+=usr.savedplayer2
			if(usr.savedplayer3!=null)
				plist+=usr.savedplayer3
			if(usr.savedplayer4!=null)
				plist+=usr.savedplayer4
			if(usr.savedplayer5!=null)
				plist+=usr.savedplayer5
			if(usr.savedplayer6!=null)
				plist+=usr.savedplayer6
			if(usr.savedplayer7!=null)
				plist+=usr.savedplayer7
			if(usr.savedplayer8!=null)
				plist+=usr.savedplayer8
			var/mob/M=input("UnEquip From Who?","UEoP")as anything in plist
			if(O.layer==pantslayer)
				usr.pantsUEoP(M,O)
				return
			if(O.layer==armorlayer)
				usr.armorUEoP(M,O)
				return
			if(O.layer==handslayer)
				usr.handsUEoP(M,O)
				return
			if(O.layer==feetlayer)
				usr.feetUEoP(M,O)
				return
			if(O.layer==shieldlayer)
				usr.shieldUEoP(M,O)
				return
			else
				usr.weaponUEoP(M,O)
				return

		pantsEoP(mob/M,obj/O)
			if(M:level>=O.levelrequired)
				if(M:pants==null)
					if(O.suffix==""||O.suffix==null)
						O.suffix="EoP"
						if(M:sex=="Female")
							O.icon=O.ficon
						else
							O.icon=O.micon
						M:pants=O
						M:pantsoverlay=O.icon
						if(M:race=="Gauld")
							M:pantsoverlay=null
						M:overlays += M:pantsoverlay
						view()<<"[M] equips their [O]"
						M:str+=O.strup
						M:def+=O.defup
						M:dex+=O.dexup
						M:agi+=O.agiup
						M:mgc+=O.mgcup
						M:mgcdef+=O.mgcdefup
						M:mstr+=O.strup
						M:mdef+=O.defup
						M:mdex+=O.dexup
						M:magi+=O.agiup
						M:mmgc+=O.mgcup
						M:mmgcdef+=O.mgcdefup
						M:fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"They already have pants equiped."
					return
			else
				usr<<"They need to be level [O.levelrequired] to equip this!"
		pantsUEoP(mob/M,obj/O)
			if(M:pants==O)
				M:pants=null
				M:overlays-=M:pantsoverlay
				M:pantsoverlay=null
				view()<<"[M] unequips their [O]"
				M:str-=O.strup
				M:def-=O.defup
				M:dex-=O.dexup
				M:agi-=O.agiup
				M:mgc-=O.mgcup
				M:mgcdef-=O.mgcdefup
				M:mstr-=O.strup
				M:mdef-=O.defup
				M:mdex-=O.dexup
				M:magi-=O.agiup
				M:mmgc-=O.mgcup
				M:mmgcdef-=O.mgcdefup
				O.suffix=""
				return
			else
				usr<<"They don't have this equiped."




		armorEoP(mob/M,obj/O)
			if(M:level>=O.levelrequired)
				if(M:armor==null)
					if(O.suffix==""||O.suffix==null)
						O.suffix="EoP"
						if(M:sex=="Female")
							O.icon=O.ficon
						else
							O.icon=O.micon
						M:armor=O
						M:armoroverlay=O.icon
						if(M:race=="Gauld")
							M:armoroverlay=null
						M:overlays += M:armoroverlay
						view()<<"[M] equips their [O]"
						M:overlays-=M:hairover
						M:overlays+=M:hairover
						M:str+=O.strup
						M:def+=O.defup
						M:dex+=O.dexup
						M:agi+=O.agiup
						M:mgc+=O.mgcup
						M:mgcdef+=O.mgcdefup
						M:mstr+=O.strup
						M:mdef+=O.defup
						M:mdex+=O.dexup
						M:magi+=O.agiup
						M:mmgc+=O.mgcup
						M:mmgcdef+=O.mgcdefup
						M:fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"They already have armor equiped."
					return
			else
				usr<<"They need to be level [O.levelrequired] to equip this!"
		armorUEoP(mob/M,obj/O)
			if(M:armor==O)
				M:armor=null
				M:overlays-=M:armoroverlay
				M:armoroverlay=null
				view()<<"[M] unequips their [O]"
				M:str-=O.strup
				M:def-=O.defup
				M:dex-=O.dexup
				M:agi-=O.agiup
				M:mgc-=O.mgcup
				M:mgcdef-=O.mgcdefup
				M:mstr-=O.strup
				M:mdef-=O.defup
				M:mdex-=O.dexup
				M:magi-=O.agiup
				M:mmgc-=O.mgcup
				M:mmgcdef-=O.mgcdefup
				O.suffix=""
				return
			else
				usr<<"They don't have this equiped."





		weaponEoP(mob/M,obj/O)
			if(M:level>=O.levelrequired)
				if(M:weapon==null)
					if(O.suffix==""||O.suffix==null)
						O.suffix="EoP"
						if(M:sex=="Female")
							O.icon=O.ficon
						else
							O.icon=O.micon
						M:weapon=O
						M:weaponoverlay=O.icon
						if(M:race=="Gauld")
							M:weaponoverlay=null
						M:overlays += M:weaponoverlay
						M:weapontype=O:weapontype
						view()<<"[M] equips their [O]"
						M:str+=O.strup
						M:def+=O.defup
						M:dex+=O.dexup
						M:agi+=O.agiup
						M:mgc+=O.mgcup
						M:mgcdef+=O.mgcdefup
						M:mstr+=O.strup
						M:mdef+=O.defup
						M:mdex+=O.dexup
						M:magi+=O.agiup
						M:mmgc+=O.mgcup
						M:mmgcdef+=O.mgcdefup
						M:fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"They already have a weapon equiped."
					return
			else
				usr<<"They need to be level [O.levelrequired] to equip this!"
		weaponUEoP(mob/M,obj/O)
			if(M:weapon==O)
				M:weapon=null
				M:overlays-=M:weaponoverlay
				M:weaponoverlay=null
				M:weapontype=null
				view()<<"[M] unequips their [O]"
				M:str-=O.strup
				M:def-=O.defup
				M:dex-=O.dexup
				M:agi-=O.agiup
				M:mgc-=O.mgcup
				M:mgcdef-=O.mgcdefup
				M:mstr-=O.strup
				M:mdef-=O.defup
				M:mdex-=O.dexup
				M:magi-=O.agiup
				M:mmgc-=O.mgcup
				M:mmgcdef-=O.mgcdefup
				O.suffix=""
				return
			else
				usr<<"They don't have this equiped."




		handsEoP(mob/M,obj/O)
			if(M:level>=O.levelrequired)
				if(M:hands==null)
					if(O.suffix==""||O.suffix==null)
						O.suffix="EoP"
						if(M:sex=="Female")
							O.icon=O.ficon
						else
							O.icon=O.micon
						M:hands=O
						M:handsoverlay=O.icon
						if(M:race=="Gauld")
							M:handsoverlay=null
						M:overlays += M:handsoverlay
						view()<<"[M] equips their [O]"
						M:str+=O.strup
						M:def+=O.defup
						M:dex+=O.dexup
						M:agi+=O.agiup
						M:mgc+=O.mgcup
						M:mgcdef+=O.mgcdefup
						M:mstr+=O.strup
						M:mdef+=O.defup
						M:mdex+=O.dexup
						M:magi+=O.agiup
						M:mmgc+=O.mgcup
						M:mmgcdef+=O.mgcdefup
						M:fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"They already have something equiped on their hands."
					return
			else
				usr<<"They need to be level [O.levelrequired] to equip this!"
		handsUEoP(mob/M,obj/O)
			if(M:hands==O)
				M:hands=null
				M:overlays-=M:handsoverlay
				M:handsoverlay=null
				view()<<"[M] unequips their [O]"
				M:str-=O.strup
				M:def-=O.defup
				M:dex-=O.dexup
				M:agi-=O.agiup
				M:mgc-=O.mgcup
				M:mgcdef-=O.mgcdefup
				M:mstr-=O.strup
				M:mdef-=O.defup
				M:mdex-=O.dexup
				M:magi-=O.agiup
				M:mmgc-=O.mgcup
				M:mmgcdef-=O.mgcdefup
				O.suffix=""
				return
			else
				usr<<"They don't have this equiped."





		feetEoP(mob/M,obj/O)
			if(M:level>=O.levelrequired)
				if(M:feet==null)
					if(O.suffix==""||O.suffix==null)
						O.suffix="EoP"
						if(M:sex=="Female")
							O.icon=O.ficon
						else
							O.icon=O.micon
						M:feet=O
						M:feetoverlay=O.icon
						if(M:race=="Gauld")
							M:feetoverlay=null
						M:overlays += M:feetoverlay
						view()<<"[M] equips their [O]"
						M:str+=O.strup
						M:def+=O.defup
						M:dex+=O.dexup
						M:agi+=O.agiup
						M:mgc+=O.mgcup
						M:mgcdef+=O.mgcdefup
						M:mstr+=O.strup
						M:mdef+=O.defup
						M:mdex+=O.dexup
						M:magi+=O.agiup
						M:mmgc+=O.mgcup
						M:mmgcdef+=O.mgcdefup
						M:fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"They already have something equiped on their feet."
					return
			else
				usr<<"They need to be level [O.levelrequired] to equip this!"
		feetUEoP(mob/M,obj/O)
			if(M:feet==O)
				M:feet=null
				M:overlays-=M:feetoverlay
				M:feetoverlay=null
				view()<<"[M] unequips their [O]"
				M:str-=O.strup
				M:def-=O.defup
				M:dex-=O.dexup
				M:agi-=O.agiup
				M:mgc-=O.mgcup
				M:mgcdef-=O.mgcdefup
				M:mstr-=O.strup
				M:mdef-=O.defup
				M:mdex-=O.dexup
				M:magi-=O.agiup
				M:mmgc-=O.mgcup
				M:mmgcdef-=O.mgcdefup
				O.suffix=""
				return
			else
				usr<<"They don't have this equiped."





		shieldEoP(mob/M,obj/O)
			if(M:level>=O.levelrequired)
				if(M:shield==null)
					if(O.suffix==""||O.suffix==null)
						O.suffix="EoP"
						if(M:sex=="Female")
							O.icon=O.ficon
						else
							O.icon=O.micon
						M:shield=O
						M:shieldoverlay=O.icon
						if(M:race=="Gauld")
							M:shieldoverlay=null
						M:overlays += M:shieldoverlay
						view()<<"[M] equips their [O]"
						M:str+=O.strup
						M:def+=O.defup
						M:dex+=O.dexup
						M:agi+=O.agiup
						M:mgc+=O.mgcup
						M:mgcdef+=O.mgcdefup
						M:mstr+=O.strup
						M:mdef+=O.defup
						M:mdex+=O.dexup
						M:magi+=O.agiup
						M:mmgc+=O.mgcup
						M:mmgcdef+=O.mgcdefup
						M:fixoverlays()
						return
					else
						usr<<"This is already being worn!"
				else
					usr<<"They already have something equiped as their shield."
					return
			else
				usr<<"They need to be level [O.levelrequired] to equip this!"
		shieldUEoP(mob/M,obj/O)
			if(M:shield==O)
				M:shield=null
				M:overlays-=M:shieldoverlay
				M:shieldoverlay=null
				view()<<"[M] unequips their [O]"
				M:str-=O.strup
				M:def-=O.defup
				M:dex-=O.dexup
				M:agi-=O.agiup
				M:mgc-=O.mgcup
				M:mgcdef-=O.mgcdefup
				M:mstr-=O.strup
				M:mdef-=O.defup
				M:mdex-=O.dexup
				M:magi-=O.agiup
				M:mmgc-=O.mgcup
				M:mmgcdef-=O.mgcdefup
				O.suffix=""
				return
			else
				usr<<"They don't have this equiped."
