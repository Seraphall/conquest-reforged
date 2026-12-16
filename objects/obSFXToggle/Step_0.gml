/// @description Set Position
event_inherited();
if placement == "title"
{
	x = 1376;
	y = 864;	
}
else if placement == "menu"
{
	x = 960;
	y = 203;
	
}
else if placement == "game"
{
	x = 1421;
	y = 365;
}
else if placement == "end"
{ 
	x = 1376;
	y = 864; 
}
//Guide pages: beside the page title, in the middle of the gap to the page arrow (see scGuide)
if room == rmInfoScreen
{
	x = scGuideAudioX(1);
	y = GUIDE_AUDIO_Y;
}
