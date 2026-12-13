if obPlayer2.T2AUp == false
{
	if obPlayer2.enAv >= 2
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUpgrade, false, 7); }
		obPlayer2.T2AUp = true;
		obPlayer2.enAv -= 2;
		instance_destroy();
	}
	else if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
}