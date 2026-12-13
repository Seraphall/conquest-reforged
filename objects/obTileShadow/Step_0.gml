/// @desc
visible = true;
with (obAbsoluteUnit)
{
	if obGameMaster.gameType == "MP"
	{
		if pController == obGameMaster.activePlayer
		{
				if scHexDistance(id, other) <= scUnitRange(id) { other.visible = false; }
		}
	}
	else
	{
		if npc == false
		{
				if scHexDistance(id, other) <= scUnitRange(id) { other.visible = false; }
		}	
	}
}









