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
	
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snSave, false, 7); }
		scSaveGame("save1.json");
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
	
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snSave, false, 7); }
			scSaveGame("campaign1.json");
		}
	}
}