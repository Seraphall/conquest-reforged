event_inherited();
//Target Tiles
if x == inst_4062A36D_2.x && y == inst_4062A36D_2.y { targetTile = inst_27E2A3A3_2; }
if x == inst_27E2A3A3_2.x && y == inst_27E2A3A3_2.y { targetTile = inst_24D3AA23_4_2; }
if x == inst_24D3AA23_4_2.x && y == inst_24D3AA23_4_2.y { targetTile = inst_7AF88B6_2_2; }
if x == inst_7AF88B6_2_2.x && y == inst_7AF88B6_2_2.y { targetTile = inst_4E865AA9_4_2; }
if x == inst_4E865AA9_4_2.x && y == inst_4E865AA9_4_2.y { targetTile = inst_744E6E8B_4_2_2; }
if x == inst_744E6E8B_4_2_2.x && y == inst_744E6E8B_4_2_2.y { targetTile = inst_7E27A034_4_2_2; }

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_2
	{
		scFastMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}