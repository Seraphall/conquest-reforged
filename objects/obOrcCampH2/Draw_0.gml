/// @desc
if visible == true
{
	draw_self();
	scBuildingHealthDraw(x, y - 40); //one heart with the number
}

// **DEBUG** Display unit distance
/*
if obPlayer1.selectedUnit != noone
{
	unitDist = distance_to_object(obPlayer1.selectedUnit);
	scDrawText(x, y, unitDist);
}
*/