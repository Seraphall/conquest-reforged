function scT2Up2(fac){
	yOffset = 25;
	switch (fac)
	{
		case "Empire":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spArmoredIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spArmoredIconG, 0 , x, y);
			}
			break;
		case "Clan":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spHealerIconEn, 0 , x, y);
			}
			else
			{
				draw_sprite(spHealerIconG, 0 , x, y);
			}
			break;
		case "Necropolis":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spUndyingIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spUndyingIconG, 0 , x, y);
			}
			break;
		case "Tower":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spDoubleStrikeIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spDoubleStrikeIconG, 0 , x, y);
			}
			break;
		case "Faeland":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spEnergyIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spEnergyIconG, 0 , x, y);
			}
			break;
		case "Inferno":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spDoubleStrikeIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spDoubleStrikeIconG, 0 , x, y);
			}
			break;
		case "Mountain":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spEnergyIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spEnergyIconG, 0 , x, y);
			}
			break;
		case "Ziggurat":
			if obGameMaster.activePlayer.enAv >= 2
			{
				draw_sprite(spSlowIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spSlowIconG, 0 , x, y);
			}
			break;
	}
}