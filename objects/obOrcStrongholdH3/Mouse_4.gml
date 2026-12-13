/// @desc
if scInputLocked() { exit; } //Handoff screen is up

if obPlayer1.selectedUnit != noone
{
	if obPlayer1.selectedUnit.attacks > 0 { scBaseAttack(obPlayer1.selectedUnit); }	
}


//HV--;