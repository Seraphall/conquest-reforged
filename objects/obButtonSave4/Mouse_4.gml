/// @description Save Game
if obGameMaster.turnNumber >= 1 && room != rmInfoScreen
{
	if obGameMaster.gameType == "MP"
	{
		if obGameMaster.activePlayer.selectedUnit != noone 
		{ 
			obGameMaster.activePlayer.selectedUnit.selected = false;
			obGameMaster.activePlayer.selectedUnit = noone; 
		}
	
		sfx(snSave);
		scSaveGame(scMpSaveFile(4));
	}
	else
	{
		if obGameMaster.activePlayer != obPlayer2
		{
			if obGameMaster.activePlayer.selectedUnit != noone 
			{ 
				obGameMaster.activePlayer.selectedUnit.selected = false;
				obGameMaster.activePlayer.selectedUnit = noone; 
			}
	
			sfx(snSave);
			scSaveGame("campaign4.json");
		}
	}
}