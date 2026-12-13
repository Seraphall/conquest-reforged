// Inherit the parent event
event_inherited();

if obGameMaster.turnNumber == 0 
{ 
	draw_sprite(spChaotic, 0, x - 12, y + 25);
	draw_sprite(spRandomPass, 0, x + 12, y + 25);
}