///@desc Increase Energy Charge per Turn
if obGameMaster.pCharge < 10 { obGameMaster.pCharge += 1; }
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }