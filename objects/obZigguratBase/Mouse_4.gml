// Go to Faction Showcase
//if room == rmStartMenu { room_goto(rmZigguratDisplay); }
//if room == rmZigguratDisplay { room_goto(rmStartMenu); }

//If room is Start Menu, go to Faction Showcase for this faction
if room == rmStartMenu
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
	obInfo.roomType = "showcase";
	obAudioMaster.placement = "game";
	room_goto(rmZigguratShowcase);
}

if room == rmStartMenuCampaign
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 0); }	
}