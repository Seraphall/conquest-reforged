if obPlayer2.T3BUp == false
{
	if obPlayer2.enAv >= 3
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUpgrade, false, 7); }
		obPlayer2.T3BUp = true;
		obPlayer2.enAv -= 3;
		instance_destroy();
	}
	else if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
}