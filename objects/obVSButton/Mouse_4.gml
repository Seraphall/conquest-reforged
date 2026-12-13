if scMenuLocked() { exit; } //Online: waiting on the other player
obGameMaster.gameType = "MP";
sfx(snTwinkle);
audio_stop_sound(obJukebox.currentTrack);
obJukebox.currentTrack = snStartMenu;
obAudioMaster.placement = "menu";
room_goto(rmStartMenu);
instance_destroy(self);