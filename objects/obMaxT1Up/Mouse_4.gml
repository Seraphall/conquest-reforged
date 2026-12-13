///@desc Increase T1 Limit
if obGameMaster.t1Limit < 9 { obGameMaster.t1Limit += 1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }