/// @desc The base and its health (full hearts, then the lost ones)
if visible == true
{
	draw_self();
	var xOffset = (MHV - 1) * 12.5;
	for (var i = 0; i < MHV; i++)
	{
		draw_sprite(spHealthIcon, 0, x + xOffset, y - 52);
		xOffset -= 25;
	}
	xOffset = (MHV - 1) * 12.5;
	for (var i = 0; i < LHV; i++)
	{
		draw_sprite(spHealthIconEmpty, 0, x + xOffset, y - 52);
		xOffset -= 25;
	}
}
