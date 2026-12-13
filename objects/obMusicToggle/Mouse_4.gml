/// @description Music Toggle
if obJukebox.on == true 
{ 
	bv = obGameMaster.bgmVol;
	obJukebox.on = false;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
}
else 
{ 
	obJukebox.on = true; 
	obGameMaster.bgmVol = bv;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
}