if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFactionSelect, false, 7); }
obInfo.toggle = true;
obInfo.roomType = "menu";
obAudioMaster.placement = "menu";
room_goto(rmStartMenu);