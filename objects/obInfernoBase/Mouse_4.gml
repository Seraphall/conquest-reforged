if scMenuLocked() { exit; } //Online: waiting on the other player
// Go to Faction Showcase
//if room == rmStartMenu { room_goto(rmInfernoDisplay); }
//if room == rmInfernoDisplay { room_goto(rmStartMenu); }

//If room is Start Menu, go to Faction Showcase for this faction
if room == rmStartMenu
{
	sfx(snButtonClick);
	obInfo.roomType = "showcase";
	obAudioMaster.placement = "game";
	room_goto(rmInfernoShowcase);
}

if room == rmStartMenuCampaign
{
	sfx(snError, 0);	
}