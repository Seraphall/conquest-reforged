/// @description
if obGameMaster.info < 2
{
	draw_self();	
}
draw_set_color(c_black);
if obGameMaster.info == 1
{
	var yoff = 60;
	draw_text(x, y - yoff, "Tile Types");
}
draw_set_color(c_white);