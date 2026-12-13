event_inherited();
//Target Tiles
if x == inst_20ACED5B_2.x && y == inst_20ACED5B_2.y { targetTile = inst_2E0A0DEB_2; }
if x == inst_2E0A0DEB_2.x && y == inst_2E0A0DEB_2.y { targetTile = inst_57435D5C_2; }
if x == inst_57435D5C_2.x && y == inst_57435D5C_2.y { targetTile = inst_362FEA58_2; }
if x == inst_362FEA58_2.x && y == inst_362FEA58_2.y { targetTile = inst_4B092FA8_2; }
if x == inst_4B092FA8_2.x && y == inst_4B092FA8_2.y { targetTile = inst_27A7AC75_2_2; }
if x == inst_27A7AC75_2_2.x && y == inst_27A7AC75_2_2.y { targetTile = inst_17715C55_3_2; }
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