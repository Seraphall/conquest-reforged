if scMenuLocked() { exit; } //Online: waiting on the other player
// Go to Faction Showcase
//if room == rmStartMenu { room_goto(rmEmpireDisplay); }
//if room == rmEmpireDisplay { room_goto(rmStartMenu); }

//If room is Start Menu, go to Faction Showcase for this faction
if room == rmStartMenu
{
	sfx(snButtonClick);
	obInfo.roomType = "showcase";
	obAudioMaster.placement = "game";
	room_goto(rmEmpireShowcase);
}

if room == rmStartMenuCampaign
{
	sfx(snFactionSelect);
	obPlayer1.faction = "Empire";
	obPlayer2.faction = "Clan";
	obGameMaster.tileTheme = "dirt";
	scSetCursor(obPlayer1.faction); //the faction's cursor from the briefing on
	room_goto(rmMissionSelect); //the mission list (pick a reached mission there)
}