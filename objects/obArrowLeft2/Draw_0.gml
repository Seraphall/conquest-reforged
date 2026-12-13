/// @description
if obGameMaster.info > 2
{
	draw_self();
}
draw_set_color(c_black);
var yoff = 60;
switch (obGameMaster.info)
{
	case 3:
		draw_text(x, y - yoff, "Intro");
	break;
	case 4:
		draw_text(x, y - yoff, "Additional Info");
	break;
}
draw_set_color(c_white);