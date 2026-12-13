if obGameMaster.turnNumber > 0
{
	var xOffset = 25;
	for(var i = 0; i < MHV; i++)
	{
		draw_sprite(spHealthIcon, 0, (x + 25) + xOffset, y - 200);
		xOffset -= 25;
	}
	xOffset = 25;
	for(var i = 0; i < LHV; i++)
	{
		draw_sprite(spHealthIconEmpty, 0, (x + 25) + xOffset, y - 200);
		xOffset -= 25;
	}
	xOffset = 25;
	for (var i = 0; i < obPlayer1.enTo; i++)
	{
		draw_sprite(spEnergyIconEmpty, 0, (x + 13) + xOffset, y - 180);
		xOffset -= 25;
	}
	xOffset = 25;
	for (var i = 0; i < obPlayer1.enAv; i++)
	{
		draw_sprite(spEnergyIcon, 0, (x + 13) + xOffset, y - 180);
		xOffset -= 25;
	}
	
	if obGameMaster.activePlayer == obPlayer1
	{
		draw_sprite(spIconBorderT1Small, 0, x, y + 200);
		draw_text(x, y + 190, string(obPlayer1.T1Count) + "/" + string(obPlayer1.T1Cap))
		draw_sprite(spIconBorderT2Small, 0, x, y + 240);
		draw_text(x, y + 230, string(obPlayer1.T2Count) + "/" + string(obPlayer1.T2Cap))
		draw_sprite(spIconBorderT3Small, 0, x, y + 280);
		draw_text(x, y + 270, string(obPlayer1.T3Count) + "/" + string(obPlayer1.T3Cap))
	}
}

draw_self();

if obPlayer1.command == false && obGameMaster.turnNumber >= 25 && obGameMaster.commanderOn == true
{
	if obPlayer1.enAv >= 3 { draw_sprite(spCommanderUp, 0, x, y + 40); }
	else { draw_sprite(spCommanderUpG, 0, x, y + 40); }
}