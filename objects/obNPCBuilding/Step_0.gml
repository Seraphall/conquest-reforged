/// @desc
visible = false;
with (obAbsoluteUnit)
{
	if npc == false
	{
			var dist = distance_to_object(other);
			if ranged == false
			{
				if dist <= 55 { other.visible = true; }
			}
			else
			{
				if name == "Spider" && upTrig == false
				{
					if dist <= 140 { other.visible = true; }
				}
				else
				{
					if dist <= 130 { other.visible = true; }
				}
			}
	}
}

myTurn = obNPCTurnTracker.actionCount + 1;