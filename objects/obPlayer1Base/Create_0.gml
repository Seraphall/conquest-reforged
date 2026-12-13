switch (obPlayer1.faction)
{
	case "Empire":
		sprite_index = spEmpireBase;
		x += 7;
		y -= 6;
		break;
	case "Clan":
		sprite_index = spClanBase;
		x += 8;
		y -= 7;
		break;
	case "Inferno":
		sprite_index = spInfernoBase;
		x += 8;
		y -= 5;
		break;
	case "Ziggurat":
		sprite_index = spZigguratBase;
		x += 8;
		y -= 4;
		break;
	case "Faeland":
		sprite_index = spFaelandBase;
		x += 8;
		y -= 5;
		break;
	case "Tower":
		sprite_index = spTowerBase;
		x += 8;
		y -= 5;
		break;
	case "Necropolis":
		sprite_index = spNecropolisBase;
		x += 8;
		y -= 5;
		break;
	case "Mountain":
		sprite_index = spMountainBase;
		x += 8;
		y -= 5;
		break;
}


MHV = obGameMaster.pHealth;
HV = obGameMaster.pHealth;
LHV = 0;
dead = false;
xOffset = 25;
depth = -1000;
