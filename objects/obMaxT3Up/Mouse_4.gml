///@desc Increase T3 Limit
if obGameMaster.t3Limit < 9 { obGameMaster.t3Limit += 1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }