/// @description
if obGameMaster.info > 1 || room == rmOptions || room == rmCredits
{
	draw_self();
}
draw_set_color(c_black);
if room == rmInfoScreen
{
	var yoff = 60;
	switch (obGameMaster.info)
	{
		case 2:
			draw_text(x, y - yoff, "Intro");
		break;
		case 3:
			draw_text(x, y - yoff, "Additional Info");
		break;
		case 4:
			draw_text(x, y - yoff, "Terms/Traits");
		break;
	}
}

if room == rmOptions
{
	var yoff = 60;
	draw_text(x, y - yoff, "Back");		
}

if room == rmCredits
{
	var yoff = 60;
	draw_text(x, y - yoff, "RoE");		
}
draw_set_color(c_white);