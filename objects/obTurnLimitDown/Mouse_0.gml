/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.turnLimit > 50 { obGameMaster.turnLimit -= 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
