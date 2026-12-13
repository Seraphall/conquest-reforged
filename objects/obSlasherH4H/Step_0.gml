event_inherited();
//Target Tiles
if x == inst_F60CC39_2_4.x && y == inst_F60CC39_2_4.y { targetTile = inst_24D3AA23_4_4; }
if x == inst_24D3AA23_4_4.x && y == inst_24D3AA23_4_4.y { targetTile = inst_7E06DCC6_4_4; }
if x == inst_7E06DCC6_4_4.x && y == inst_7E06DCC6_4_4.y { targetTile = inst_2CBF7A0F_2_4; }
if x == inst_2CBF7A0F_2_4.x && y == inst_2CBF7A0F_2_4.y { targetTile = inst_4E865AA9_4_4; }
if x == inst_4E865AA9_4_4.x && y == inst_4E865AA9_4_4.y { targetTile = inst_744E6E8B_4_2_4; }
if x == inst_744E6E8B_4_2_4.x && y == inst_744E6E8B_4_2_4.y { targetTile = inst_7E27A034_4_2_4; }

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_4
	{
		scMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}