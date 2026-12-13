function scT1Up3(fac){
	switch (fac)
	{
		case "Empire":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spArmoredIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spArmoredIconG, 0 , x, y);
			}
			break;
		case "Clan":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spMoveIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spMoveIconG, 0 , x, y);
			}
			break;
		case "Necropolis":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spSlowIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spSlowIconG, 0 , x, y);
			}
			break;
		case "Tower":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spArmoredIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spArmoredIconG, 0 , x, y);
			}
			break;
		case "Faeland":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spArmoredIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spArmoredIconG, 0 , x, y);
			}
			break;
		case "Inferno":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spWoundIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spWoundIconG, 0 , x, y);
			}
			break;
		case "Mountain":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spArmoredIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spArmoredIconG, 0 , x, y);
			}
			break;
		case "Ziggurat":
			if obGameMaster.activePlayer.enAv >= 1
			{
				draw_sprite(spMoveIcon, 0 , x, y);
			}
			else
			{
				draw_sprite(spMoveIconG, 0 , x, y);
			}
			break;
	}
}