if obPlayer1.T2BUp == false
{
	if obPlayer1.enAv >= 2
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUpgrade, false, 7); }
		obPlayer1.T2BUp = true;
		obPlayer1.enAv -= 2;
		instance_destroy();
	}
	else if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
}