mob/proc
	startgamemovie(/**/)
		if(src!=null)
			src.loc=locate(84,8,6)
			src.dir=1
			src<<sound('battlemusic.mid',1)
			src.movable=1
			var/ypos=src.y
			gohere
			ypos+=1
			src.client.eye=locate(src.x,ypos,src.z)
			sleep(1)
			if(ypos<84)
				goto gohere
			src.showtext="Jordan: We're here for the 'Soul Key'.~"
			src.showtext2="Jordan: We know your king has it!       Now hand it over!~"
			src.showtext3="Aulderaun Guard: We must protect the    King!~"
			src.showtext4="Jordan: You really think you can stop   me!?~"
			src.showtext5="Jordan: Have at them, my pets!~"
			src.showtext6="Jordan: What!? Who are you!?~"
			src.showtext7="I won't let you harm the King!~"
			src.showtext8="Jordan: Hrmph, You too huh? Like lambs  to the slaughter...~"
			src.showtext9="Jordan: Mwa ha ha ha ha!!!~"
			src.talkbox()
			src.showtext()
	brokenbridge(/**/)
		if(src!=null)
			src.dir=1
			src.movable=1
			sleep(5)
			src.showtext="Guards?~"
			src.showtext2="Excuse me, is there a problem with the  bridge?~"
			src.showtext3="Guard: The bridge is currently closed   for repairs.~"
			src.showtext4="I need to get across, is the bridge     still useable?~"
			src.showtext5="Guard: By order of the King I'm not to  allow anyone to pass.~"
			src.showtext6="But you dont understand, I need to see  the King!~"
			src.showtext7="Guard: You'll just have to take the boat Theres a port East of here.~"
			src.showtext8="Guard: Here, show this PassPort to the  Sailor for passage to Aulderaun~"
			src.showtext9="              --PassPort Obtained--~"
			src.talkbox()
			src.showtext()
			var/templist=new/list()
			templist+=src.passports
			src.passports=templist
			src.passports+="Dregar"
			src.passports+="Aulderaun"
			src.passports+="Cancel"
			templist=new/list()
			templist+=src.moviesseen
			src.moviesseen=templist
			src.moviesseen+="bridge"
	kingscene(/**/)
		if(src!=null)
			src.movable=1
			src.showtext="King: Welcome to my Castle, what is it  you need?~"
			src.showtext2="Majesty, I've seen something in my      dreams.~"
			src.showtext3="King: Oh?~"
			src.showtext4="I've seen Aulderaun falling to an attack by Fire Dragons.~"
			src.showtext5="King: No need to worry, I'm confident in the Aulderaun Guard.~"
			src.showtext6="But you dont understand, They'll be over run by the Dragons!~"
			src.showtext7="King: I said theres no need to worry,   now, you are dismissed.~"
			src.showtext8="But sire you mus--~"
			src.showtext9="King: Guards! Remove Them!~"
			src.talkbox()
			src.showtext()
	kingscene1(/**/)
		if(src!=null)
			src.movable=1
			var/mob/N=new/mob/Random/Aulderaun_Guard
			var/mob/M=new/mob/Random/Aulderaun_Guard
			N.loc=locate(35,45,3)
			N.dir=NORTH
			M.loc=locate(37,45,3)
			M.dir=NORTH
			sleep(5)
			var/counter=0
			walkup
			N.y+=1
			M.y+=1
			counter+=1
			sleep(5)
			if(counter<7)
				goto walkup
			N.dir=EAST
			M.dir=WEST
			sleep(10)
			counter=0
			walkdown
			N.y-=1
			M.y-=1
			src.y-=1
			counter+=1
			sleep(5)
			if(counter<3)
				goto walkdown
			src.showtext="Wait! What about a... a 'Soul Key'?~"
			src.showtext2="King: How do you know about that?~"
			src.showtext3="It was in my dream...~"
			src.showtext4="King: Guards, you can release them~"
			src.showtext5="King: I appologize for my inhospitality.  Please, tell me what you know~"
			src.showtext6="Actually, thats about all...~"
			src.showtext7="King: Hmm, Would you be willing to help   our Kingdom?~"
			src.showtext8="I suppose...  How can I help?~"
			src.showtext9="King: According to you we're going to   need additional men~"
			src.talkbox()
			src.showtext()
			sleep(70)
			del N
			del M
	kingscene2(/**/)
		if(src!=null)
			src.showtext="King: Right now, we have a major part of our troops stationed at Emnet~"
			src.showtext2="King: Suposidly Jordan was plotting to     attack there~"
			src.showtext3="King: Would you be willing to travel to Emnet and gather reinforcements?~"
			src.showtext4="Sounds easy enough... I guess I'll go~"
			src.showtext5="King: Alright, travel with the Messanger from Emnet, His name is Strai~"
			src.showtext6="King: Having him with you should make      the Troops easier to Recruit~"
			src.showtext7="King: To reach Emnet you'll have to take the ship from Zydoc to Xelion~"
			src.showtext8="King: To get to Zydoc from here take the   cave beside of the Castle~"
			src.showtext9="King: It will lead you to the base of   the mountain.~"
			src.talkbox()
			src.showtext()
	kingscene3(/**/)
		if(src!=null)
			src.showtext="King: But beware, There are monsters who inhabit those caves~"
			src.showtext2="King: Once you reach the other side,    head West to Zydoc~"
			src.showtext3="King: The docks are in the South West   Section of Zydoc~"
			src.showtext4="King: When you get to Xelion speak with a man named Kribit~"
			src.showtext5="King: He will give you further            Instructions for your mission.~"
			src.showtext6="I understand sire, I shall return as    soon as possible~"
			src.showtext7="King: Here are passports for Zydoc and  Xelion, Good luck to you~"
			src.showtext8="              --Joined With Strai--~"
			src.showtext9="              --PassPort Obtained--~"
			src.talkbox()
			src.showtext()
			var/templist=new/list()
			templist+=src.passports
			src.passports=templist
			src.passports-="Cancel"
			src.passports+="Zydoc"
			src.passports+="Xelion"
			src.passports+="Cancel"
			templist=new/list()
			templist+=src.moviesseen
			var/mob/NS=new/mob/partner
			NS.name="Strai"
			NS.icon='strai.dmi'
			NS.class="Hero"
			NS.race="Human"
			NS.addname()
			NS.owner=src
			NS.z=99
			sleep(1)
			levelagain
			if(NS.level<src.level)
				NS.exp=NS.nexp
				NS.levelcheck()
			if(NS.level<src.level)
				goto levelagain
			NS.mstr+=25
			NS.str+=25
			NS.mdef+=25
			NS.def+=25
			sleep(1)
			src.savedplayer6=NS
			src.storypoint="Heading to Emnet to gather Troops"
			src.moviesseen=templist
			src.moviesseen+="gotStrai"



