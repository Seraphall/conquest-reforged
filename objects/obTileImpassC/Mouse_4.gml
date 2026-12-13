if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0
{
	instance_change(obTileChaosC, false);
	terrain = "none";
	var coin = choose(1, 2);
	if coin == 1 { passable = "true"; }
	else { passable = "false"; }
	if coin == 1 { scRandomPass(); }
	else { scRandomImpass(); }
}
else { scTileMoveClick(); }