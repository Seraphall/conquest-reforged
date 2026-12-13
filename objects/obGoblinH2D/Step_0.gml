event_inherited();
//Target Tiles
if x == inst_25CDEB1E_2.x && y == inst_25CDEB1E_2.y { targetTile = inst_7014955F_2; }
if x == inst_7014955F_2.x && y == inst_7014955F_2.y { targetTile = inst_4430DB43_4_2; }
if x == inst_4430DB43_4_2.x && y == inst_4430DB43_4_2.y { targetTile = inst_2CBF7A0F_2_2; }
if x == inst_2CBF7A0F_2_2.x && y == inst_2CBF7A0F_2_2.y { targetTile = inst_1DA667C7_4_2; }
if x == inst_1DA667C7_4_2.x && y == inst_1DA667C7_4_2.y { targetTile = inst_59A5F08A_4_2_2; }
if x == inst_59A5F08A_4_2_2.x && y == inst_59A5F08A_4_2_2.y { targetTile = inst_744E6E8B_4_2_2; }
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