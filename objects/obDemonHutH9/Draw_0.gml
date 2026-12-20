/// @desc The hut and its health pips (as H2's camp)
if visible == true
{
	draw_self();
	var xOffset = 25 * (MHV - 1) / 2; //centred over the hut
	for(var i = 0; i < MHV; i++)
	{
		draw_sprite(spHealthIcon, 0, x + xOffset, y - 40);
		xOffset -= 25;
	}
	xOffset = 25 * (MHV - 1) / 2;
	for(var i = 0; i < LHV; i++)
	{
		draw_sprite(spHealthIconEmpty, 0, x + xOffset, y - 40);
		xOffset -= 25;
	}
}