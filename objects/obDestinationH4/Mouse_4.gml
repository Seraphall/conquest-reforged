/// @desc
if scInputLocked() { exit; } //Handoff screen is up

if obPlayer1.selectedUnit != noone
{
	if obPlayer1.selectedUnit.name == "Ryelius"
	{
		//Ryelius has to be next to the destination, with a move left
		if obPlayer1.selectedUnit.moves > 0 && scHexDistance(obPlayer1.selectedUnit, id) <= 1
		{
			sfx(snCommander, 0);
			HV = 0;
		}
	}
}