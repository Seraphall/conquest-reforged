/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.suddenTurn > 1 { obGameMaster.suddenTurn -= 1; }
	sfx(snButtonClick);
	clickTime = 0;
}
