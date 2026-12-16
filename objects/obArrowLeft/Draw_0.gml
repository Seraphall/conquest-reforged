/// @description
if (room == rmInfoScreen && obGameMaster.info > 3) || room == rmOptions || room == rmCredits
{
	draw_self();
}
draw_set_color(c_black);
if room == rmInfoScreen
{
	var yoff = 60;
	if obGameMaster.info == 4 { scDrawText(x, y - yoff, scText("guide.terms")); }
}

if room == rmOptions
{
	var yoff = 60;
	scDrawText(x, y - yoff, "Back");		
}

if room == rmCredits
{
	var yoff = 60;
	scDrawText(x, y - yoff, "RoE");		
}
draw_set_color(c_white);