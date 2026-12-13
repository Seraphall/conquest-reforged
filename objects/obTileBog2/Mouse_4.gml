if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0 { sprite = irandom_range(1, 2); }
else { scTileMoveClick(); }