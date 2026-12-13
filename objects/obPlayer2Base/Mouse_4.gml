if obGameMaster.activePlayer.selectedUnit != noone  && obGameMaster.activePlayer.selectedUnit.pController != obPlayer2
{
	if obGameMaster.activePlayer.selectedUnit.attacks >= 1 { scBaseAttackP2(); }	
}

if obGameMaster.activePlayer.selectedUnit != noone && obGameMaster.activePlayer.selectedUnit.pController == obPlayer2 && obGameMaster.commanderOn == true
{
	if obPlayer2.command == false && obPlayer2.enAv >= 3 && obGameMaster.turnNumber >= 25 && obGameMaster.activePlayer.selectedUnit.tile != "D"
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snCommander, false, 0); }
		if obGameMaster.activePlayer.selectedUnit.Tier == 1
		{
			if !steam_get_achievement("HOLDING_OUT_FOR_A_HERO") steam_set_achievement("HOLDING_OUT_FOR_A_HERO");
		}
		obGameMaster.activePlayer.selectedUnit.commander = true;
		obPlayer2.command = true;
		obPlayer2.enAv -= 3;
	}
	else if obPlayer2.command == false && obPlayer2.enAv < 3 && obGameMaster.turnNumber >= 25
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
	}
}