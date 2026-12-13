event_inherited();
if x == inst_17715C55_3_2.x && y == inst_17715C55_3_2.y { targetTile = inst_1991117E_4_2; }
if x == inst_1991117E_4_2.x && y == inst_1991117E_4_2.y { targetTile = inst_65C334FE_2_2; }
if x == inst_65C334FE_2_2.x && y == inst_65C334FE_2_2.y { targetTile = inst_59A5F08A_4_2_2; }
if x == inst_59A5F08A_4_2_2.x && y == inst_59A5F08A_4_2_2.y { targetTile = inst_7E27A034_4_2_2; }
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