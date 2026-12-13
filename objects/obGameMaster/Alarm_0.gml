///@desc Turn Count ++

scSetCursor(activePlayer.faction);
turnNumber++;
activePlayer.turnCount++;
if activePlayer.enTo < activePlayer.enMa { activePlayer.enTo++; }
activePlayer.enAv += pCharge;
if instance_exists(obNPC) { obNPC.turnTaken = false; }
if instance_exists(obNPCBuilding) { obNPCBuilding.turnTaken = false; }