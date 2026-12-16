/// @desc
if visible == true
{
	draw_self();
	var xOffset = 25;
	for(var i = 0; i < MHV; i++)
	{
		draw_sprite(spHealthIcon, 0, x + xOffset, y - 40);
		xOffset -= 25;
	}
	xOffset = 25;
	for(var i = 0; i < LHV; i++)
	{
		draw_sprite(spHealthIconEmpty, 0, x + xOffset, y - 40);
		xOffset -= 25;
	}
}

// **DEBUG** Display unit distance
/*
if obPlayer1.selectedUnit != noone
{
	unitDist = distance_to_object(obPlayer1.selectedUnit);
	scDrawText(x, y, unitDist);
}
*/