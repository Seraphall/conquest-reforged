function scT2Up1(fac){
	yOffset = 25;
	switch (fac)
	{
		case "Empire":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spMoveIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spMoveIconG, 0 , x, y);
			}
			break;
		case "Clan":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spDoubleStrikeIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spDoubleStrikeIconG, 0 , x, y);
			}
			break;
		case "Necropolis":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spCrippleIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spCrippleIconG, 0 , x, y);
			}
			break;
		case "Tower":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spFlyingIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spFlyingIconG, 0 , x, y);
			}
			break;
		case "Faeland":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spSlowIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spSlowIconG, 0 , x, y);
			}
			break;
		case "Inferno":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spFrenzyIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spFrenzyIconG, 0 , x, y);
			}
			break;
		case "Mountain":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spDoubleStrikeIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spDoubleStrikeIconG, 0 , x, y);
			}
			break;
		case "Ziggurat":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spEnergyIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spEnergyIconG, 0 , x, y);
			}
			break;
	}
}