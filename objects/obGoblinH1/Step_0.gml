event_inherited();
//Target Tiles
if x == inst_FB62D5F_1.x && y == inst_FB62D5F_1.y { targetTile = inst_2DF81922_1; }
if x == inst_2DF81922_1.x && y == inst_2DF81922_1.y { targetTile = inst_25CDEB1E_1; }
if x == inst_25CDEB1E_1.x && y == inst_25CDEB1E_1.y { targetTile = inst_5A7A8F4C_2_1; }
if x == inst_5A7A8F4C_2_1.x && y == inst_5A7A8F4C_2_1.y { targetTile = inst_4430DB43_4_1; }
if x == inst_4430DB43_4_1.x && y == inst_4430DB43_4_1.y { targetTile = inst_2CBF7A0F_2_1; }
if x == inst_2CBF7A0F_2_1.x && y == inst_2CBF7A0F_2_1.y { targetTile = inst_4E865AA9_4_1; }
if x == inst_4E865AA9_4_1.x && y == inst_4E865AA9_4_1.y { targetTile = inst_59A5F08A_4_2_1; }
if x == inst_59A5F08A_4_2_1.x && y == inst_59A5F08A_4_2_1.y { targetTile = inst_7E27A034_4_2_1; }
if x == inst_3CB812C8_1.x && y == inst_3CB812C8_1.y { targetTile = inst_FB62D5F_1; }
if x == inst_28DCD0AE_1.x && y == inst_28DCD0AE_1.y { targetTile = inst_FB62D5F_1; }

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