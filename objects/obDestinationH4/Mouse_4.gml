/// @desc
if scInputLocked() { exit; } //Handoff screen is up

if obPlayer1.selectedUnit != noone
{
	if obPlayer1.selectedUnit.name == "Ryelius"
	{
		if obPlayer1.selectedUnit.moves > 0
		{
			sfx(snCommander, 0);
			HV = 0;
		}
	}
}