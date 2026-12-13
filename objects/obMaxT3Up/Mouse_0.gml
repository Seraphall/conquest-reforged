/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.t3Limit < 9 { obGameMaster.t3Limit += 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
