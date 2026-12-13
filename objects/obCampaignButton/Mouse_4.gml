if scMenuLocked() { exit; } //Online: waiting on the other player
obGameMaster.gameType = "SP";
sfx(snTwinkle);
audio_stop_sound(obJukebox.currentTrack);
obJukebox.currentTrack = snStartMenu;
obAudioMaster.placement = "menu";
room_goto(rmStartMenuCampaign);
instance_destroy(self);