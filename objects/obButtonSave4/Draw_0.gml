if obGameMaster.turnNumber >= 1 && room != rmInfoScreen
{
	//Draw self
	draw_self();

	//Draw text
	draw_sprite(spSave4, 0, x, y);
}
