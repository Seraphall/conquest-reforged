/// @desc
//Campaign: nothing sets roomType on the way into a briefing or a level, so follow the room
if room == rmMission || room == rmMissionSelect { roomType = "briefing"; }
else if room == rmLevelH1 || room == rmLevelH2 || room == rmLevelH3 || room == rmLevelH4 || room == rmLevelH5 || room == rmLevelH6 || room == rmLevelH7 || room == rmLevelH8 || room == rmLevelH9 || room == rmLevelH10 || room == rmLevelTemplate || scTutorialRoom() { roomType = "game"; }

if roomType = "menu"
{
	x = 960;
	y = 335;
	sprite_index = spInfo;	
}
else if roomType = "briefing"
{
	//To the right of the Start button (spButtonS is 256px wide, centred at 960, 960)
	x = 1170;
	y = 950;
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






