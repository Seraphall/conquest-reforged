if obGameMaster.t1Up == true && obPlayer2.turnCount >= 8
{
	switch (obPlayer2.faction)
	{
		case "Empire":
			sprite_index = spEmpireT1Up;
			break;
		case "Clan":
			sprite_index = spClanT1Up;
			break;
		case "Inferno":
			sprite_index = spInfernoT1Up;
			break;
		case "Ziggurat":
			sprite_index = spZigguratT1Up;
			break;
		case "Faeland":
			sprite_index = spFaelandT1Up;
			break;
		case "Tower":
			sprite_index = spTowerT1Up;
			break;
		case "Necropolis":
			sprite_index = spNecropolisT1Up;
			break;
		case "Mountain":
			sprite_index = spMountainT1Up;
			break;
	}
}
draw_self();