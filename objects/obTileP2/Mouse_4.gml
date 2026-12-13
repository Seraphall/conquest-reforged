if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0 { scPlayerTileDraw(obPlayer2); }
else { scTileMoveClick(); }