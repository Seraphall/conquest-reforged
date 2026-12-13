/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.pCharge > 1 { obGameMaster.pCharge -= 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
