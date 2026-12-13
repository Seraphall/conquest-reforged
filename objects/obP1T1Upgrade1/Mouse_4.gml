if obPlayer1.T1AUp == false
{
	if obPlayer1.enAv >= 1
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUpgrade, false, 7); }
		obPlayer1.T1AUp = true;
		obPlayer1.enAv -= 1;
		instance_destroy();
	}
	else if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
}
