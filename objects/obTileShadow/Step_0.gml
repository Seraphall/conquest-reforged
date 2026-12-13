/// @desc
visible = true;
with (obAbsoluteUnit)
{
	if obGameMaster.gameType == "MP"
	{
		if pController == obGameMaster.activePlayer
		{
				var dist = distance_to_object(other);
				if ranged == false
				{
					if dist <= 35 { other.visible = false; }
				}
				else
				{
					if name == "Spider" && upTrig == false
					{
						if dist <= 122 { other.visible = false; }
					}
					else
					{
						if dist <= 110 { other.visible = false; }
					}
				}
		}
	}
	else
	{
		if npc == false
		{
				var dist = distance_to_object(other);
				if ranged == false
				{
					if dist <= 35 { other.visible = false; }
				}
				else
				{
					if name == "Spider" && upTrig == false
					{
						if dist <= 122 { other.visible = false; }
					}
					else
					{
						if dist <= 110 { other.visible = false; }
					}
				}
		}	
	}
}









