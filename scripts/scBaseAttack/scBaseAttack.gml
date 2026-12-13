/// Unit attacks this base/building (call on the base). Melee reaches 45px; ranged reaches
/// rangedReach px (110 for player bases, 120 for campaign buildings).
/// Replaces scBaseAttackP1, scBaseAttackP2 and scBaseAttackNPC, which were copies.
function scBaseAttack(unit, rangedReach = 110){
	var attackerDist = distance_to_object(unit);
	if unit.ranged == false
	{
		if attackerDist <= 45
		{
			sfx(snBaseHit, 0);
			unit.attacks -= 1;
			unit.image_index = 0;
			unit.state = "attacking";
			unit.alarm[5] = 30;
			if unit.AV > 1 
			{ 
				switch (unit.Tier)
				{
					case 1:
						if unit.upTrig == false
						{
							HV -= scRoll(1, unit.AV);
						}
						else
						{
							HV -= scRoll(2, unit.AV);	
						}
						break;
					case 2:
						if unit.upTrig == false
						{
							HV -= scRoll(2, unit.AV);
						}
						else
						{
							HV -= scRoll(3, unit.AV);	
						}
						break;
					case 3:
						if  unit.upTrig == false
						{
							HV -= scRoll(3, unit.AV);
						}
						else
						{
							HV -= scRoll(4, unit.AV);	
						}
						break;
				}
			}
			else { HV -= unit.AV; }
		}
	}
	else
	{
		if attackerDist > 45 && attackerDist <= rangedReach
		{
			sfx(snBaseHit, 0);
			if !steam_get_achievement("SHOT_THROUGH_THE_BASE") steam_set_achievement("SHOT_THROUGH_THE_BASE");
			unit.attacks -= 1;
			unit.moves -= 1;
			unit.image_index = 0;
			unit.state = "attacking";
			unit.alarm[5] = 30;
			if unit.AV > 1
			{ 
				switch (unit.Tier)
				{
					case 1:
						HV -= scRoll(1, unit.AV);
						break;
					case 2:
						HV -= scRoll(2, unit.AV);
						break;
					case 3:
						HV -= scRoll(3, unit.AV);
						break;
				}
			}
			else { HV -= unit.AV; }
		}
	}
}