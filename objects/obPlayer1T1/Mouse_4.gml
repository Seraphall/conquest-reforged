if obGameMaster.activePlayer == obPlayer1 && obGameMaster.turnNumber > 0
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	obPlayer1.selecting = true;
	obGameMaster.deployment = true;
	scUnitSelectT1(obPlayer1);
}

