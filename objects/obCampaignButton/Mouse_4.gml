obGameMaster.gameType = "SP";
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTwinkle, false, 7); }
audio_stop_sound(obJukebox.currentTrack);
obJukebox.currentTrack = snStartMenu;
obAudioMaster.placement = "menu";
room_goto(rmStartMenuCampaign);
instance_destroy(self);