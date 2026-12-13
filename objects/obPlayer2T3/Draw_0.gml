if obGameMaster.t3Up == true && obPlayer2.turnCount >= 12
{
	switch (obPlayer2.faction)
	{
		case "Empire":
			sprite_index = spEmpireT3Up;
			break;
		case "Clan":
			sprite_index = spClanT3Up;
			break;
		case "Inferno":
			sprite_index = spInfernoT3Up;
			break;
		case "Ziggurat":
			sprite_index = spZigguratT3Up;
			break;
		case "Faeland":
			sprite_index = spFaelandT3Up;
			break;
		case "Tower":
			sprite_index = spTowerT3Up;
			break;
		case "Necropolis":
			sprite_index = spNecropolisT3Up;
			break;
		case "Mountain":
			sprite_index = spMountainT3Up;
			break;
	}
}
draw_self();