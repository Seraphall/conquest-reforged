/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.bgmVol > 0 { obGameMaster.bgmVol -= 0.1; }
	sfx(snButtonClick);
	clickTime = 0;
}
