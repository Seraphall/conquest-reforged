/// @description Set Position
event_inherited();
if placement == "title"
{
	x = 481;
	y = 863;
	sprite_index = spArrowUpBlack;	
}
else if placement == "menu"
{
	x = 895;
	y = 72;
	sprite_index = spArrowUpBlack;
}
else if placement == "game"
{
	x = 480;
	y = 327;
	sprite_index = spArrowUpBlackSmol;
}
else if placement == "end"
{ 
	x = 481;
	y = 863;
	sprite_index = spArrowUpBlack; 
}
//Guide pages: beside the page title, in the middle of the gap to the page arrow (see scGuide)
if room == rmInfoScreen
{
	x = scGuideAudioX(-1) - 65;
	y = GUIDE_AUDIO_Y - 1;
	sprite_index = spArrowUpBlack;
}
