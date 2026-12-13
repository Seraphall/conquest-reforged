if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0
{
	scRandomImpass();
}
else { scTileMoveClick(); }