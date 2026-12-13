obGameMaster.gameType = "MP";
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTwinkle, false, 7); }
audio_stop_sound(obJukebox.currentTrack);
obJukebox.currentTrack = snStartMenu;
obAudioMaster.placement = "menu";
room_goto(rmStartMenu);
instance_destroy(self);