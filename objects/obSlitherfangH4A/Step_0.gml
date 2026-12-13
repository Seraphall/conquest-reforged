/// @desc
event_inherited();
//Target Tiles
if x == inst_5EDECA9_4.x && y == inst_5EDECA9_4.y { targetTile = inst_2004A3BA_3; }
if x == inst_2004A3BA_3.x && y == inst_2004A3BA_3.y { targetTile = inst_536114F9_4; }
if x == inst_536114F9_4.x && y == inst_536114F9_4.y { targetTile = inst_F60CC39_2_4; }
if x == inst_F60CC39_2_4.x && y == inst_F60CC39_2_4.y { targetTile = inst_24D3AA23_4_4; }
if x == inst_24D3AA23_4_4.x && y == inst_24D3AA23_4_4.y { targetTile = inst_3199C117_3_4_4; }
if x == inst_3199C117_3_4_4.x && y == inst_3199C117_3_4_4.y { targetTile = inst_74E0432B_4_4; }
if x == inst_74E0432B_4_4.x && y == inst_74E0432B_4_4.y { targetTile = inst_744E6E8B_4_2_4; }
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