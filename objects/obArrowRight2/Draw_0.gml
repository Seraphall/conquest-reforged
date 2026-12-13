/// @description
if obGameMaster.info < 3
{
	draw_self();	
}
draw_set_color(c_black);
var yoff = 60;
switch (obGameMaster.info)
{
	case 1:
		draw_text(x, y - yoff, "Terms/Traits");
	break;
	case 2:
		draw_text(x, y - yoff, "Tile Types");
	break;
}
draw_set_color(c_white);