///@desc Turn Count ++

scSetCursor(activePlayer.faction);
turnNumber++;
activePlayer.turnCount++;
if activePlayer.enTo < activePlayer.enMa { activePlayer.enTo++; }
activePlayer.enAv += pCharge;