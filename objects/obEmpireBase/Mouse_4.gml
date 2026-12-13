// Go to Faction Showcase
//if room == rmStartMenu { room_goto(rmEmpireDisplay); }
//if room == rmEmpireDisplay { room_goto(rmStartMenu); }

//If room is Start Menu, go to Faction Showcase for this faction
if room == rmStartMenu
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
	obInfo.roomType = "showcase";
	obAudioMaster.placement = "game";
	room_goto(rmEmpireShowcase);
}

if room == rmStartMenuCampaign
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFactionSelect, false, 7); }
	obPlayer1.faction = "Empire";
	obPlayer2.faction = "Clan";
	obGameMaster.tileTheme = "dirt";
	obGameMaster.mission = "H1";
	room_goto(rmMission);
}