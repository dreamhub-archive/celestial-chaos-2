var/autoreboot=0
var/reboottime=0
mob/GM
	verb
		World_Options()
			set category = "GM"
			switch(input("What will you be chaning?","World Options")in list("Auto Reboot","Multi-Keying","Immediate Reboot","Player Limit","Cancel"))
				if("Auto Reboot")
					reboottime=input(usr,"Set by hours!, Set to 0 to disable","Auto Reboot Time",(reboottime/10/60/60))as num
					if(reboottime==0)
						world<<"World will no longer auto reboot"
						return
					else
						world<<"World will now automatically reboot every [reboottime] hours"
					reboottime=round(reboottime)*10*60*60
					autostuff()
				if("Immediate Reboot")
					world<<"World being rebooted by [usr]!"
					world.Reboot()
				if("Multi-Keying")
					switch(alert(usr,"Turn Multi-Keying On or Off?","Multi-Keying","On","Off"))
						if("On")
							multikeying="On"
							world<<"Multi-Keying has been enabled"
						if("Off")
							multikeying="Off"
							world<<"Multi-Keying has been disabled"
				if("Player Limit")
					maxplayers=input(usr,"Set the player limit, Set to 0 for unlimited","Player Limit",maxplayers)as num
					if(maxplayers==0)
						world<<"Player Limit set to unlimited"
					else
						world<<"Player Limit set to [maxplayers]"
			statuschange()
		Edit_IS(mob/M in world)
			set category = "GM"
			var/icon_stateoes=icon_states(M.icon)
			M.icon_state=input("New Icon State...","Edit Icon State","[M.icon_state]")as anything in icon_stateoes
		Mute_World()
			set category = "GM"
			for(var/mob/M in world)
				if(M.key)
					M.mute=1
			world<<"Silence washes across the land as [usr] mutes the world"
		UnMute_World()
			set category = "GM"
			for(var/mob/M in world)
				if(M.key)
					M.mute=0
			world<<"[usr] has unmuted all players"
		Jail(mob/M in world)
			set category = "GM"
			if(M.key)
				M.loc=locate(4,95,2)
				world<<"[M] has been jailed by [usr]"
			else
				usr<<"You can only jail players"
		UnJail(mob/M in world)
			set category = "GM"
			if(M.key)
				M.loc=locate(29,18,3)
				world<<"[M] has been un-jailed by [usr]"
			else
				usr<<"You can only unjail players"
		Delete(mob/M in world)
			set category = "GM"
			del M
		Restore()
			set category = "GM"
			for(var/mob/M in world)
				M.hp = M.mhp
				M.mp=M.mmp
				M.poisoned=0
				M.stopped=0
				M.paralyzed=0
				M << "You have been restored by [src]"
		Abort()
			set category = "GM"
			autoreboot=0
			world<<"[usr] has Aborted the Reboot/Shutdown"
		Level_Player(var/mob/M in world)
			set category = "GM"
			var/newlevel=input("What is their new level","Level Player","[M.level]") as num
			if(newlevel>99)
				usr<<"Cant be over 99!!"
				return
			if(M.level<newlevel)
				world<<"[M] has been leveled to [newlevel] by [usr]"
				sleep(5)
			else
				return
			levelagain
			if(M.level<newlevel)
				M.exp=M.nexp
				M.levelcheck()
			if(M.level<newlevel)
				goto levelagain
		Fix_Overlays(var/mob/M in world)
			set category = "GM"
			M.fixoverlays()
		Goto(mob/M in world)
			set category = "GM"
			src.safe=M.safe
			src.x = M:x
			src.y = M:y
			src.z = M:z
			src.client.eye=src
			if(M.key)
				usr.monsterleveltype=M.monsterleveltype
				usr.minmonsterlevel=M.minmonsterlevel
				usr.maxmonsterlevel=M.maxmonsterlevel
			M << "[src] instantly appears before you!"
			src << "You appear before [M]"
		Play_Music(M as sound)
			set category = "GM"
			world << sound(M)
			world<<"[usr] has played [M]"

		Mute(mob/M in world)
			set category = "GM"
			if(M.mute==0)
				M.mute=1
				world << "[M] has been muted by [usr]"
				return
			if(M.mute==1)
				M.mute=0
				world<<"[M] has been unmuted by [usr]"
				return

		Ban(mob/M in world)
			set category = "GM"
			switch(alert("Ban [M]!?","Ban Player","Yes","No"))
				if("Yes")
					if(M.key)
						if(M.GM==0)
							banned+=M.key
							banned+="[M.client.address]-[M.key]"
							world << "[M] has been Banned by [usr]"
							del M
						else
							usr<<"Remove this players GM before banning them"
							M<<"[usr] tried to ban you!"
					else
						usr<<"You can only ban players"
		UnBan(var/M in banned)
			set category = "GM"
			if(M in banned)
				switch(alert("UnBan [M]!?","UnBan Player","Yes","No"))
					if("Yes")
						banned-=M
						for(var/mob/G in world)
							if(G.GM>=1)
								G << "[M] has been UnBanned by [usr]"
			else
				usr<<"That key isnt banned"

		Bring(mob/M in world)
			set category = "GM"
			if(M.key)
				M.safe=usr.safe
				M.x = src:x
				M.y = src:y
				M.z = src:z
				M.client.view="13x13"
				M.client.eye=M
				M.monsterleveltype=usr.monsterleveltype
				M.minmonsterlevel=usr.minmonsterlevel
				M.maxmonsterlevel=usr.maxmonsterlevel
				M << "You have been summoned by [usr]"
				src << "You have summoned [M]"
			else
				usr<<"You can only summon players"


		ChangeWorldName()
			set category = "GM"
			world.name = input("What is the new world name?","Change World Name",world.name)

		ChangeWorldStatus()
			set category="GM"
			statusnote = input("What is the new world status?","Change World Status",statusnote)
			statusnote=copytext(statusnote,1,500)
			statuschange()

		Announce(message as message)
			set category = "GM"
			set name = "Announce"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<hr><center><font color=red><b>Announcement From [src]:</b><br>[message]</font></center><hr>"

		Reboot()
			set category = "GM"
			autoreboot=1
			world << "<b><font color = red>World will reboot in 30 seconds! - [usr]"
			sleep(250)
			world << "<b><font color = red>World will reboot in 5 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>World will reboot in 4 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>World will reboot in 3 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>World will reboot in 2 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>World will reboot in 1 second! - [usr]"
			sleep(10)
			if(autoreboot==1)
				world.Reboot()
			else
				world<<"<b><font color = red>Reboot has been Aborted"

		Shutdown()
			set category = "GM"
			autoreboot=1
			world << "<b><font color = red>Server will shut down in 30 seconds! - [usr]"
			sleep(250)
			world << "<b><font color = red>Server will shut down in 5 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>Server will shut down in 4 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>Server will shut down in 3 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>Server will shut down in 2 seconds! - [usr]"
			sleep(10)
			world << "<b><font color = red>Server will shut down in 1 seconds! - [usr]"
			sleep(10)
			if(autoreboot==1)
				del world
			else
				world<<"<b><font color = red>Shut Down has been Aborted"

		Clear_World_News()
			set category = "GM"
			worldmessage=new/list()
			world<<"The World News/Forums have been reset by [usr]"

		Add_GM(mob/M in world)
			set category = "GM"
			switch(input("Grant what level GM?","Add GM")in list("Temp","1","2","3","4","Cancel"))
				if("1")
					M.GM=1
					M.gmjob="lvl 1 GM"
					world<< "<b>[M] has been granted level 1 GM commands by [usr]!"
					M.GMcheck()
					return
				if("2")
					M.GM=2
					M.gmjob="lvl 2 GM"
					world<< "<b>[M] has been granted level 2 GM commands by [usr]!"
					M.GMcheck()
					return
				if("3")
					M.GM=3
					M.gmjob="lvl 3 GM"
					world<< "<b>[M] has been granted level 3 GM commands by [usr]!"
					M.GMcheck()
					return
				if("4")
					if(usr.key=="Strai")
						M.GM=4
						M.gmjob="lvl 4 GM"
						world<< "<b>[M] has been granted level 4 GM commands by [usr]!"
						M.GMcheck()
						return
					else
						usr<<"Only Strai can grant level 4 GM!"
				if("Temp")
					M.verbs += /mob/GM/verb/Restore
					M.verbs += /mob/GM/verb/Goto
					M.verbs += /mob/GM/verb/Announce
					M.verbs += /mob/GM/verb/Bring
					M.verbs += /mob/GM/verb/Disconnect
					M.verbs += /mob/GM/verb/Mute
					world<< "<b>[M] has been granted Temp GM commands by [usr]!"
					M<<"These powers will be lost once you log off"
					return
		Remove_GM(mob/M in world)
			set category = "GM"
			if(usr.GM<=M.GM)
				usr<<"Your level of GM isnt high enough to do this!"
				return
			M.verbs -= /mob/GM/verb/Restore
			M.verbs -= /mob/GM/verb/Goto
			M.verbs -= /mob/GM/verb/Announce
			M.verbs -= /mob/GM/verb/Remove_GM
			M.verbs -= /mob/GM/verb/Shutdown
			M.verbs -= /mob/GM/verb/Reboot
			M.verbs -= /mob/GM/verb/Add_GM
			M.verbs -= /mob/GM/verb/ChangeWorldName
			M.verbs -= /mob/GM/verb/ChangeWorldStatus
			M.verbs -= /mob/GM/verb/Bring
			M.verbs -= /mob/GM/verb/Edit
			M.verbs -= /mob/GM/verb/Create
			M.verbs -= /mob/GM/verb/Disconnect
			M.verbs -= /mob/GM/verb/Mute
			M.verbs -= /mob/GM/verb/Play_Music
			M.GM=0
			world<< "<b>[usr] has taken [M]'s GM commands!"


		Create(O as null|anything in typesof(/obj,/mob))
			set category = "GM"
			set name = "Create"
			set desc="(object) Create a new mob, or obj"

			if(!O)
				return

			var/item = new O(usr.loc)
			usr << "You create \a [item:name]."
			view() << "\The [item:name] appears infront of [usr]."

		Edit(obj/O as obj|mob|turf|area in world)
			set category = "GM"
			set name = "Edit"
			set desc="(target) Edit a target item's variables"
			var/variable = input("Which var?","Var") in O.vars
			var/default
			var/typeof = O.vars[variable]
			var/dir
			if(variable=="GM")
				usr<<"This cannot be edited!"
				return

			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Variable appears to be <b>NUM</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Variable appears to be <b>TEXT</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Variable appears to be <b>ICON</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Variable appears to be <b>LIST</b>."
				usr << "*** Warning!  Lists are uneditable in s_admin! ***"
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				usr << "*** Warning!  Clients are uneditable in s_admin! ***"
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"

			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","type","reference","icon","file","restore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("restore to default")
					O.vars[variable] = initial(O.vars[variable])

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon


mob/GM/verb/GetIcon(O in view())
	set category="GM"
	usr << ftp(O:icon)

mob/GM/verb/Disconnect(mob/M in world)
	set category="GM"
	switch(alert("Disconnect [M]!?","Disconnect Player","Yes","No"))
		if("Yes")
			if(M.key)
				if(M.GM<usr.GM)
					world<<"[M] has been disconnected by [usr]"
					del M
				else
					usr<<"You can only disconect players with lower level GM then you!"
					M<<"[usr] tried to disconect you"
			else
				usr<<"You can only disconect players"


mob/verb/gimmiegeticon()
	set hidden = 1
	usr.verbs += /mob/GM/verb/GetIcon

mob/proc/GMcheck(/**/)
	if(src.GM>=5)
		if(src.key!="Strai")
			usr<<"Ebil GM Stealer!"
			return
	if(src.GM>=1)
		src.verbs += /mob/GM/verb/Announce
		src.verbs += /mob/GM/verb/Mute
		src.verbs += /mob/GM/verb/Goto
		src.verbs += /mob/GM/verb/Fix_Overlays
		src<<"You have been recognized as a level [src.GM] GM"
	if(src.GM>=2)
		src.verbs += /mob/GM/verb/Bring
		src.verbs += /mob/GM/verb/Restore
		src.verbs += /mob/GM/verb/Jail
		src.verbs += /mob/GM/verb/UnJail
	if(src.GM>=3)
		src.verbs += /mob/GM/verb/Edit
		src.verbs += /mob/GM/verb/Edit_IS
		src.verbs += /mob/GM/verb/Create
		src.verbs += /mob/GM/verb/Disconnect
		src.verbs += /mob/GM/verb/Play_Music
		src.verbs += /mob/GM/verb/Mute_World
		src.verbs += /mob/GM/verb/UnMute_World
		src.verbs += /mob/GM/verb/Ban
		src.verbs += /mob/GM/verb/UnBan
	if(src.GM>=4)
		src.verbs += /mob/GM/verb/Add_GM
		src.verbs += /mob/GM/verb/Remove_GM
		src.verbs += /mob/GM/verb/Shutdown
		src.verbs += /mob/GM/verb/Reboot
		src.verbs += /mob/GM/verb/ChangeWorldName
		src.verbs += /mob/GM/verb/ChangeWorldStatus
		src.verbs += /mob/GM/verb/World_Options
		src.verbs += /mob/GM/verb/Level_Player
		src.verbs += /mob/GM/verb/Clear_World_News
		src.verbs += /mob/GM/verb/Abort
	if(src.GM>=5)
		src.verbs += /mob/GM/verb/Delete