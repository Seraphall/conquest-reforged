/// @description Close Guide
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snCloseScroll, false, 0); }
obInfo.toggle = true;
obInfo.roomType = "menu";
obGameMaster.info = 0;
if obGameMaster.gmRoom == rmStartMenu { room_goto(rmStartMenu);  }
else if obGameMaster.gmRoom == rmStartMenuCampaign { room_goto(rmStartMenuCampaign);  }
else if variable_global_exists("guideSnapshot") { scBeginLoad(global.guideSnapshot); }
