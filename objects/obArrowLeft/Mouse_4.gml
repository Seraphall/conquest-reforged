/// @desc Go Back
if room == rmInfoScreen
{
	if obGameMaster.info > 1 
	{ 
		sfx(snTurnPage, 0);
		obGameMaster.info--; 
	}
}

if room == rmOptions
{
	sfx(snCloseScroll, 0);
	obInfo.toggle = true;
	room_goto(rmStartMenu);	
}

if room == rmCredits
{
	sfx(snTurnPage, 0);
	room_goto(rmOptions);	
}
