///@desc Increase Turn Limit
obGameMaster.turnLimit += 1;
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }