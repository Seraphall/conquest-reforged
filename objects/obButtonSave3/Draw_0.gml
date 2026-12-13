if obGameMaster.turnNumber >= 1 && room != rmInfoScreen
{
	//Draw self
	draw_self();

	//Draw text
	draw_sprite(spSave3, 0, x, y);
}
