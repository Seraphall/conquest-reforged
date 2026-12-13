// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// Heal this unit with healer (run in the patient's scope). See scCmdHealValid.
function scHeal(healer){
	var healerTier = healer.Tier;
	var healVal = 0;
	switch (healerTier)
	{
		case 1:
			healVal = 1
		break;
		
		case 2:
			healVal = scRoll(1, 2);
		break;
		
		case 3:
			healVal = scRoll(2, 3);
		break;
	}
	sfx(snHeal);
	healer.attacks -= 1;
	healer.healCount--;
	healer.state = "attacking";
	healer.image_index = 0;
	healer.alarm[5] = 30;
	heal = healVal;
	scStatsHeal(healer, id, healVal); //match stats
	target = true;
	alarm[7] = 60;
	alarm[8] = 30;
}