if obPlayer1.T3BUp == false
{
	if obPlayer1.enAv >= 3
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUpgrade, false, 7); }
		obPlayer1.T3BUp = true;
		obPlayer1.enAv -= 3;
		instance_destroy();
	}
	else if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
}