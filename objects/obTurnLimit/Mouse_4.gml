/// @desc
if turnsLimited == false
{
	turnsLimited = true;
	obGameMaster.limitTurns = true;
	sfx(snButtonClick, 0);
}
else
{
	turnsLimited = false;
	obGameMaster.limitTurns = false;
	sfx(snButtonClick, 0);	
}