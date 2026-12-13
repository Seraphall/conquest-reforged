/// @desc
if suddenToggle == false
{
	suddenToggle = true;
	obGameMaster.suddenDeath = true;
	sfx(snButtonClick, 0);
}
else
{
	suddenToggle = false;
	obGameMaster.suddenDeath = false;
	sfx(snButtonClick, 0);	
}