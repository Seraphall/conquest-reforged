event_inherited();
//Target Tiles
if x == inst_4B092FA8_3.x && y == inst_4B092FA8_3.y { targetTile = inst_27A7AC75_2_3; }
if x == inst_27A7AC75_2_3.x && y == inst_27A7AC75_2_3.y { targetTile = inst_5E2C14EB_3_4_3; }
if x == inst_5E2C14EB_3_4_3.x && y == inst_5E2C14EB_3_4_3.y { targetTile = inst_1DA667C7_4_3; }
if x == inst_1DA667C7_4_3.x && y == inst_1DA667C7_4_3.y { targetTile = inst_59A5F08A_4_2_3; }
if x == inst_59A5F08A_4_2_3.x && y == inst_59A5F08A_4_2_3.y { targetTile = inst_7E27A034_4_2_3; }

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