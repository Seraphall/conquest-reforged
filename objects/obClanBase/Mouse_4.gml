if scMenuLocked() { exit; } //Online: waiting on the other player
// Go to Faction Showcase
//if room == rmStartMenu { room_goto(rmClanDisplay); }
//if room == rmClanDisplay { room_goto(rmStartMenu); }

//If room is Start Menu, go to Faction Showcase for this faction
if room == rmStartMenu
{
	sfx(snButtonClick);
	obInfo.roomType = "showcase";
	obAudioMaster.placement = "game";
	room_goto(rmClanShowcase);
}

if room == rmStartMenuCampaign
{
	sfx(snError, 0);	
}