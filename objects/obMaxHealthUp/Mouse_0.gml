/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.pHealth < 10 { obGameMaster.pHealth += 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
