/// Unit attacks this base/building (call on the base). Like attacks on units, reach is
/// counted in hexes: melee from a neighbouring hex, ranged from scUnitRange (2) hexes away.
/// Replaces scBaseAttackP1, scBaseAttackP2 and scBaseAttackNPC, which were copies.
function scBaseAttack(unit){
	var attackerDist = scHexDistance(id, unit);
	if unit.ranged == false
	{
		if attackerDist <= 1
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
		if attackerDist > 1 && attackerDist <= scUnitRange(unit)
		{
			sfx(snBaseHit, 0);
			scAchieve("SHOT_THROUGH_THE_BASE", unit.pController);
			scProjectile(unit, id); //only a picture: the base takes the damage now, as before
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