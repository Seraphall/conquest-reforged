/// @description Set Position
event_inherited();
if placement == "title"
{
	x = 1439;
	y = 863;
	sprite_index = spArrowDownBlack;	
}
else if placement == "menu"
{
	x = 1025;
	y = 202;
	sprite_index = spArrowDownBlack;
}
else if placement == "game"
{
	x = 1421;
	y = 405;
	sprite_index = spArrowDownBlackSmol;
}
else if placement == "end"
{ 
	x = 1439;
	y = 863;
	sprite_index = spArrowDownBlack; 
}
//Guide pages: beside the page title, in the middle of the gap to the page arrow (see scGuide)
if room == rmInfoScreen
{
	x = scGuideAudioX(1) + 65;
	y = GUIDE_AUDIO_Y - 1;
	sprite_index = spArrowDownBlack;
}
