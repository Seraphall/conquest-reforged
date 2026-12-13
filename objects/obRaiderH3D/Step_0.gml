event_inherited();
//Target Tiles
if x == inst_25CDEB1E_3.x && y == inst_25CDEB1E_3.y { targetTile = inst_7014955F_3; }
if x == inst_7014955F_3.x && y == inst_7014955F_3.y { targetTile = inst_7E06DCC6_4_3; }
if x == inst_7E06DCC6_4_3.x && y == inst_7E06DCC6_4_3.y { targetTile = inst_7AF88B6_2_3; }
if x == inst_7AF88B6_2_3.x && y == inst_7AF88B6_2_3.y { targetTile = inst_74E0432B_4_3; }
if x == inst_74E0432B_4_3.x && y == inst_74E0432B_4_3.y { targetTile = inst_744E6E8B_4_2_3; }
if x == inst_744E6E8B_4_2_3.x && y == inst_744E6E8B_4_2_3.y { targetTile = inst_7E27A034_4_2_3; }


if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_3
	{
		scFastMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}