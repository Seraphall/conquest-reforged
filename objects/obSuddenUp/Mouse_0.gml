/// @desc
clickTime++;
if clickTime == 10 
{
	obGameMaster.suddenTurn += 1;
	sfx(snButtonClick);
	clickTime = 0;
}
