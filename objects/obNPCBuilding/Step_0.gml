/// @desc
visible = false;
with (obAbsoluteUnit)
{
	if npc == false
	{
			if scHexDistance(id, other) <= scUnitRange(id) { other.visible = true; }
	}
}

myTurn = obNPCTurnTracker.actionCount + 1;