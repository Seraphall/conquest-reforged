event_inherited();
//Target Tiles
if x == inst_705135E1_2_2.x && y == inst_705135E1_2_2.y { targetTile = inst_1F9B272B_2_2; }
if x == inst_1F9B272B_2_2.x && y == inst_1F9B272B_2_2.y { targetTile = inst_282E4577_3_2; }
if x == inst_282E4577_3_2.x && y == inst_282E4577_3_2.y { targetTile = inst_744E6E8B_4_2_2; }
if x == inst_744E6E8B_4_2_2.x && y == inst_744E6E8B_4_2_2.y { targetTile = inst_7E27A034_4_2_2; }

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_2
	{
		scMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}