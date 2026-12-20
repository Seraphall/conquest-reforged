/// @desc Hit it with the selected unit
if scInputLocked() { exit; } //Handoff screen is up

if obPlayer1.selectedUnit != noone && dead == false
{
	if obPlayer1.selectedUnit.attacks > 0 { scBaseAttack(obPlayer1.selectedUnit); }
}