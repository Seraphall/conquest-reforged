///@desc Increase Volume
if obGameMaster.bgmVol < 1 { obGameMaster.bgmVol += 0.1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }