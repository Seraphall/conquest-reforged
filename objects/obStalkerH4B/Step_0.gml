/// @desc
event_inherited();
//Target Tiles
if x == inst_7014955F_4.x && y == inst_7014955F_4.y { targetTile = inst_7E06DCC6_4_4; }
if x == inst_7E06DCC6_4_4.x && y == inst_7E06DCC6_4_4.y { targetTile = inst_2CBF7A0F_2_4; }
if x == inst_2CBF7A0F_2_4.x && y == inst_2CBF7A0F_2_4.y { targetTile = inst_1DA667C7_4_4; }
if x == inst_1DA667C7_4_4.x && y == inst_1DA667C7_4_4.y { targetTile = inst_59A5F08A_4_2_4; }
if x == inst_59A5F08A_4_2_4.x && y == inst_59A5F08A_4_2_4.y { targetTile = inst_7E27A034_4_2_4; }


if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if targetTile != inst_7E27A034_4_2_4
	{
		scFastMobileNPC();
	}
	else
	{
		alarm[0] = 15;	
	}
}
