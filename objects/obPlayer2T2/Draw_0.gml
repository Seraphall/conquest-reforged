if obGameMaster.t2Up == true && obPlayer2.turnCount >= 10
{
	switch (obPlayer2.faction)
	{
		case "Empire":
			sprite_index = spEmpireT2Up;
			break;
		case "Clan":
			sprite_index = spClanT2Up;
			break;
		case "Inferno":
			sprite_index = spInfernoT2Up;
			break;
		case "Ziggurat":
			sprite_index = spZigguratT2Up;
			break;
		case "Faeland":
			sprite_index = spFaelandT2Up;
			break;
		case "Tower":
			sprite_index = spTowerT2Up;
			break;
		case "Necropolis":
			sprite_index = spNecropolisT2Up;
			break;
		case "Mountain":
			sprite_index = spMountainT2Up;
			break;
	}
}
draw_self();