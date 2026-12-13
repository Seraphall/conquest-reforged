/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.sfxVol < 1 { obGameMaster.sfxVol += 0.1; }
	sfx(snButtonClick);
	clickTime = 0;
}
