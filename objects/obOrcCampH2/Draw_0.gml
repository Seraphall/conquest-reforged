/// @desc
if visible == true
{
	draw_self();
	scBuildingHealthDraw(); //one heart with the number, bottom right like a unit's
}

// **DEBUG** Display unit distance
/*
if obPlayer1.selectedUnit != noone
{
	unitDist = distance_to_object(obPlayer1.selectedUnit);
	scDrawText(x, y, unitDist);
}
*/