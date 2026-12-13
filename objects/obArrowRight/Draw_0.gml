/// @description
if obGameMaster.info < 4 || room == rmOptions
{
	draw_self();	
}
draw_set_color(c_black);
if room == rmInfoScreen
{
	var yoff = 60;
	switch (obGameMaster.info)
	{
		case 1:
			draw_text(x, y - yoff, "Additional Info");
		break;
		case 2:
			draw_text(x, y - yoff, "Terms/Traits");
		break;
		case 3:
			draw_text(x, y - yoff, "Tile Types");
		break;
	}
		
}

if room == rmOptions
{
	var yoff = 60;
	draw_text(x, y - yoff, "Credits");		
}
draw_set_color(c_white);
