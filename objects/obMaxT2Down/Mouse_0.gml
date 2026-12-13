/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.t2Limit > 1 { obGameMaster.t2Limit -= 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
