/// @desc
//Campaign: nothing sets roomType on the way into a briefing or a level, so follow the room
if room == rmMission { roomType = "briefing"; }
else if room == rmLevelH1 || room == rmLevelH2 || room == rmLevelH3 || room == rmLevelH4 || room == rmLevelH5 || room == rmLevelTemplate { roomType = "game"; }

if roomType = "menu"
{
	x = 960;
	y = 335;
	sprite_index = spInfo;	
}
else if roomType = "briefing"
{
	//Below the mission text, above the Start button
	x = 960;
	y = 760;
	sprite_index = spInfo;
}
else if roomType = "game"
{
	x = 873;
	y = 850;
	sprite_index = spInfoSmall;
}
else if roomType = "showcase"
{
	x = 873;
	y = 840;
	sprite_index = spInfoSmall;	
}

if room == rmGameOver { instance_destroy(self); }






