if obPlayer2.T1CUp == false
{
	if obPlayer2.enAv >= 1
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUpgrade, false, 7); }
		obPlayer2.T1CUp = true;
		obPlayer2.enAv -= 1;
		instance_destroy();
	}
	else if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }
}