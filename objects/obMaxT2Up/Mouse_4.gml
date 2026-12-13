///@desc Increase T2 Limit
if obGameMaster.t2Limit < 9 { obGameMaster.t2Limit += 1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }