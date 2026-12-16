/// @description
if (room == rmInfoScreen && obGameMaster.info < 4) || room == rmOptions
{
	draw_self();	
}
draw_set_color(c_black);
if room == rmInfoScreen
{
	var yoff = 60;
	if obGameMaster.info == 3 { scDrawText(x, y - yoff, scText("guide.tiles")); }
}

if room == rmOptions
{
	var yoff = 60;
	scDrawText(x, y - yoff, "Credits");		
}
draw_set_color(c_white);
