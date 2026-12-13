if obGameMaster.activePlayer == obPlayer2 && obGameMaster.turnNumber > 0
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	obPlayer2.selecting = true;
	obGameMaster.deployment = true;
	scUnitSelectT3(obPlayer2);
}

