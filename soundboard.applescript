set audioFiles to {Â
	{name:"¥shutupyoudingdongs.wav", display:"Alright, shut up you ding dongs"}, Â
	{name:"¥arestraightpeopleokay.wav", display:"Are straight people okay?"}, Â
	{name:"¥arewegoodyouseemdispleased.wav", display:"Are we good? You seem displeased"}, Â
	{name:"¥bigslay.wav", display:"Big slay"}, Â
	{name:"¥boopboop.wav", display:"Boop boop"}, Â
	{name:"¥brilliant.wav", display:"Brilliant"}, Â
	{name:"¥callyourbluffbluff.wav", display:"Call your bluff bluff"}, Â
	{name:"¥deargodwhocaresman.wav", display:"Dear god, who cares man?"}, Â
	{name:"¥doyouwantthatsexnow.wav", display:"Do you want that sex now?"}, Â
	{name:"¥eargh.wav", display:"Eargh"}, Â
	{name:"¥eggandcress.wav", display:"Egg and cress"}, Â
	{name:"¥great.wav", display:"Great"}, Â
	{name:"¥guysimanifestedthis.wav", display:"Guys... I manifested this"}, Â
	{name:"¥heypizzaboy.wav", display:"Hey, pizza boy!"}, Â
	{name:"¥hispenis.wav", display:"His penis"}, Â
	{name:"¥iconic.wav", display:"Iconic"}, Â
	{name:"¥ombre.wav", display:"I did experiment with an ombre, though"}, Â
	{name:"¥idontcare.wav", display:"I don't care"}, Â
	{name:"¥11thhour.wav", display:"If it weren't for the 11th hour nothing would ever get done"}, Â
	{name:"¥imliterallydying.wav", display:"I'm literally dying"}, Â
	{name:"¥incrediblescenes.wav", display:"Incredible scenes"}, Â
	{name:"¥itscompletelyunethical.wav", display:"It's completely unethical"}, Â
	{name:"¥iveboggedit.wav", display:"I've bogged it"}, Â
	{name:"¥iveseenapairoftitsbefore.wav", display:"I've seen a pair of tits before"}, Â
	{name:"¥watchthischaosunfold.wav", display:"Let's keep watching this chaos unfold"}, Â
	{name:"¥mygodwtf.wav", display:"My god, wtf"}, Â
	{name:"¥noitsfineitsherjob.wav", display:"No it's fine, it's her job"}, Â
	{name:"¥omghesamazing.wav", display:"Oh my gosh he's amazing"}, Â
	{name:"¥oigormless.wav", display:"Oi, gormless!"}, Â
	{name:"¥bigbreath.wav", display:"Okay, big breath"}, Â
	{name:"¥okiedokiediddlypokie.wav", display:"Okie dokie... Diddly pokie..."}, Â
	{name:"¥owenscreams.wav", display:"Owen screams"}, Â
	{name:"¥putmeonthepodcast.wav", display:"Put me on the podcast"}, Â
	{name:"¥singit.wav", display:"Sing it"}, Â
	{name:"¥sorry.wav", display:"Sorry"}, Â
	{name:"¥howisthisnews.wav", display:"Sorry, how is this news? WHO CARES?"}, Â
	{name:"¥thatscutebye.wav", display:"That's cute... BYEEEEE"}, Â
	{name:"¥thebaythebaythebay.wav", display:"The bay the bay the bay the bay"}, Â
	{name:"¥thisisgeorgetime.wav", display:"This is George time"}, Â
	{name:"¥triggered.wav", display:"Triggered"}, Â
	{name:"¥tristaneurgh.wav", display:"Tristan Eurgh"}, Â
	{name:"¥tristanno.wav", display:"Tristan No"}, Â
	{name:"¥wellthatwereundignified.wav", display:"Well, that were undignified"}, Â
	{name:"¥weregettingthesong.wav", display:"We're getting the song"}, Â
	{name:"¥whataguy.wav", display:"What a guy!"}, Â
	{name:"¥whatareyoudoing.wav", display:"What are you doing?"}, Â
	{name:"¥wheresthegarlicsauce.wav", display:"Where's the garlic sauce?"}, Â
	{name:"¥whonamestheirpeniscoupon.wav", display:"Who names their penis coupon?"}, Â
	{name:"¥wowowow.wav", display:"Wowowow... Who is he?"}, Â
	{name:"¥yasking.wav", display:"Yaass king"}, Â
	{name:"¥youmesseditup.wav", display:"You messed it up"}, Â
	{name:"¥showmewhatyougot.mp3", display:"MISC: Show me what you got"}, Â
	{name:"¥wrongwaydownaonewaystreet.wav", display:"MISC: Wrong way down a one way street"} Â
		}

set dialogText to "Please choose from the following:" & return
set counter to 1

repeat with thisLine in audioFiles
	set dialogText to dialogText & counter & "  " & (display of thisLine) & return
	set counter to counter + 1 --increment the counter
end repeat

set userInput to text returned of (display dialog dialogText default answer "")

try
	set userChoice to userInput as integer -- Convert input to an integer
	if userChoice < 1 or userChoice > (count of audioFiles) then
		error "Invalid choice. Please enter a number between 1 and " & (count of audioFiles)
	end if
on error
	display dialog "Invalid input. Please type a number between 1 and " & (count of audioFiles)
	return
end try

set chosenFile to name of item userInput of audioFiles

do shell script "afplay '/Volumes/CCE_IN_OUT/01 - Paperwork/Misc/audio files/'" & chosenFile