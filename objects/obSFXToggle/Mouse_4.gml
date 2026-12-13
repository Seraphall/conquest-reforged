/// @description SFX Toggle
if obGameMaster.sfxVol > 0
{ 
	sv = obGameMaster.sfxVol;
	obGameMaster.sfxVol = 0;
}
else 
{ 
	obGameMaster.sfxVol = sv;
	audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); 
}