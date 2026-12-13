/// @desc
clickTime++;
if clickTime == 10 
{
	obGameMaster.turnLimit += 1;
	sfx(snButtonClick);
	clickTime = 0;
}
