/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.t1Limit > 1 { obGameMaster.t1Limit -= 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
