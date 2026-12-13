/// @description Theme Toggle Backwards
if obGameMaster.turnNumber == 0
{
	//Play button click
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
	
	//Cycle to next theme
	if obGameMaster.tileTheme == "none" { obGameMaster.tileTheme = "swamp"; }
	else if obGameMaster.tileTheme == "grasslands" { obGameMaster.tileTheme = "none"; }
	else if obGameMaster.tileTheme == "snowy" { obGameMaster.tileTheme = "grasslands"; }
	else if obGameMaster.tileTheme == "faeland" { obGameMaster.tileTheme = "snowy"; }
	else if obGameMaster.tileTheme == "desert" { obGameMaster.tileTheme = "faeland"; }
	else if obGameMaster.tileTheme == "dirt" { obGameMaster.tileTheme = "desert"; }
	else if obGameMaster.tileTheme == "scorched" { obGameMaster.tileTheme = "dirt"; }
	else if obGameMaster.tileTheme == "wasteland" { obGameMaster.tileTheme = "scorched"; }
	else if obGameMaster.tileTheme == "swamp" { obGameMaster.tileTheme = "wasteland"; }
	
	//Refresh tiles
	if object_exists(obTile)
	{
		with (obTile) { tileSet = false; }
	}
	if object_exists(obTilePass)
	{
		with (obTilePass) { scRandomPass(); }
	}
	if object_exists(obTileImpass)
	{
		with (obTileImpass) { scRandomImpass(); }
	}
	if object_exists(obTileChaos)
	{
		with (obTileChaos)
		{
			var coin = choose(1, 2);
			if coin == 1 { passable = "true"; }
			else { passable = "false"; }
			if coin == 1 { scRandomPass(); }
			else { scRandomImpass(); }	
		}
	}
}