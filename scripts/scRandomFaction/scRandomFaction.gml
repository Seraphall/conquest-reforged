// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scRandomFaction(AP){
	factionVal = irandom_range(1, 8);
	switch (factionVal)
	{
		case 1: 
			AP.faction = "Empire";
			if AP == obPlayer2 { obGameMaster.tileTheme = "grasslands"; }
			break;
		case 2:
			AP.faction = "Inferno";
			if AP == obPlayer2 { obGameMaster.tileTheme = "scorched"; }
			break;
		case 3: 
			AP.faction = "Necropolis";
			if AP == obPlayer2 { obGameMaster.tileTheme = "wasteland"; }
			break;
		case 4:
			AP.faction = "Clan";
			if AP == obPlayer2 { obGameMaster.tileTheme = "dirt"; }
			break;
		case 5: 
			AP.faction = "Tower";
			if AP == obPlayer2 { obGameMaster.tileTheme = "desert"; }
			break;
		case 6:
			AP.faction = "Faeland";
			if AP == obPlayer2 { obGameMaster.tileTheme = "faeland"; }
			break;
		case 7: 
			AP.faction = "Ziggurat";
			if AP == obPlayer2 { obGameMaster.tileTheme = "swamp"; }
			break;
		case 8:
			AP.faction = "Mountain";
			if AP == obPlayer2 { obGameMaster.tileTheme = "snowy"; }
			break;
	}
}