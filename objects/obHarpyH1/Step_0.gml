event_inherited();
//Target Tiles
if x == inst_28DCD0AE_1.x && y == inst_28DCD0AE_1.y { targetTile = inst_F60CC39_2_1; }
if x == inst_F60CC39_2_1.x && y == inst_F60CC39_2_1.y { targetTile = inst_2C5F4268_3_1; }
if x == inst_2C5F4268_3_1.x && y == inst_2C5F4268_3_1.y { targetTile = inst_3199C117_3_4_1; }
if x == inst_3199C117_3_4_1.x && y == inst_3199C117_3_4_1.y { targetTile = inst_74E0432B_4_1; }
if x == inst_74E0432B_4_1.x && y == inst_74E0432B_4_1.y { targetTile = inst_744E6E8B_4_2_1; }
if x == inst_744E6E8B_4_2_1.x && y == inst_744E6E8B_4_2_1.y { targetTile = inst_7E27A034_4_2_1; }

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_1
	{
		scMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}