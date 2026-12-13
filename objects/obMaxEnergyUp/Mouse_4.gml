///@desc Increase Player Energy
if obGameMaster.pEnergy < 10 { obGameMaster.pEnergy += 1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }