/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.pEnergy < 10 { obGameMaster.pEnergy += 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
