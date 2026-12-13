/// @description Close Guide
sfx(snCloseScroll, 0);
obInfo.toggle = true;
obInfo.roomType = "menu";
obGameMaster.info = 0;
if obGameMaster.gmRoom == rmStartMenu { room_goto(rmStartMenu);  }
else if obGameMaster.gmRoom == rmStartMenuCampaign { room_goto(rmStartMenuCampaign);  }
else if variable_global_exists("guideSnapshot")
{
	global.guideReturn = true; //back from the Guide: keep the music playing (see scRestoreState)
	if !scBeginLoad(global.guideSnapshot) { global.guideReturn = false; }
}
