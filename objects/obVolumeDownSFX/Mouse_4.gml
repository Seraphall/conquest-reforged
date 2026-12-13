///@desc Decrease Volume
if obGameMaster.sfxVol > 0 { obGameMaster.sfxVol -= 0.1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }