/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.pEnergy > 5 { obGameMaster.pEnergy -= 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
