if obGameMaster.turnNumber > 0
{
	var xOffset = 25;
	for(var i = 0; i < MHV; i++)
	{
		draw_sprite(spHealthIcon, 0, (x - 80) + xOffset, y - 200);
		xOffset += 25;
	}
	xOffset = 25;
	for(var i = 0; i < LHV; i++)
	{
		draw_sprite(spHealthIconEmpty, 0, (x - 80) + xOffset, y - 200);
		xOffset += 25;
	}
	xOffset = 25;
	for (var i = 0; i < obPlayer2.enTo; i++)
	{
		draw_sprite(spEnergyIconEmpty, 0, (x - 67) + xOffset, y - 180);
		xOffset += 25;
	}
	xOffset = 25;
	for (var i = 0; i < obPlayer2.enAv; i++)
	{
		draw_sprite(spEnergyIcon, 0, (x - 67) + xOffset, y - 180);
		xOffset += 25;
	}
	
	if obGameMaster.activePlayer == obPlayer2
	{
		draw_sprite(spIconBorderT1Small, 0, x - 2, y + 200);
		draw_text(x - 2, y + 190, string(obPlayer2.T1Count) + "/" + string(obPlayer2.T1Cap))
		draw_sprite(spIconBorderT2Small, 0, x - 2, y + 240);
		draw_text(x - 2, y + 230, string(obPlayer2.T2Count) + "/" + string(obPlayer2.T2Cap))
		draw_sprite(spIconBorderT3Small, 0, x - 2, y + 280);
		draw_text(x - 2, y + 270, string(obPlayer2.T3Count) + "/" + string(obPlayer2.T3Cap))
	}
}

draw_self();

if obPlayer2.command == false && obGameMaster.turnNumber >= 25 && obGameMaster.commanderOn == true
{
	if obPlayer2.enAv >= 3 { draw_sprite(spCommanderUp, 0, x, y + 40); }
	else { draw_sprite(spCommanderUpG, 0, x, y + 40); }	
}