///@desc Increase Player Health
if obGameMaster.pHealth < 10 { obGameMaster.pHealth += 1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }