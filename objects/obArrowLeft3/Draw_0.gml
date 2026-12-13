/// @description
if obGameMaster.info > 3
{
	draw_self();
}
draw_set_color(c_black);
if obGameMaster.info == 4
{
	var yoff = 60;
	draw_text(x, y - yoff, "Intro");
}
draw_set_color(c_white);