event_inherited();
//Target Tiles
if x == inst_4062A36D_3.x && y == inst_4062A36D_3.y { targetTile = inst_27E2A3A3_3; }
if x == inst_27E2A3A3_3.x && y == inst_27E2A3A3_3.y { targetTile = inst_24D3AA23_4_3; }
if x == inst_24D3AA23_4_3.x && y == inst_24D3AA23_4_3.y { targetTile = inst_3199C117_3_4_3; }
if x == inst_3199C117_3_4_3.x && y == inst_3199C117_3_4_3.y { targetTile = inst_74E0432B_4_3; }
if x == inst_74E0432B_4_3.x && y == inst_74E0432B_4_3.y { targetTile = inst_744E6E8B_4_2_3; }
if x == inst_744E6E8B_4_2_3.x && y == inst_744E6E8B_4_2_3.y { targetTile = inst_7E27A034_4_2_3; }

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_3
	{
		scMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}