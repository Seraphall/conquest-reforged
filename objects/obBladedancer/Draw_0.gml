//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spRegalWarriorIdle;
				break;
			case "walking":
				sprite_index = spRegalWarriorWalk;
				break;
			case "attacking":
				sprite_index = spRegalWarriorAttack;
				break;
			case "hit":
				sprite_index = spRegalWarriorHit;
				break;
			case "dying":
				sprite_index = spRegalWarriorDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spRegalWarriorIdleC;
				break;
			case "walking":
				sprite_index = spRegalWarriorWalkC;
				break;
			case "attacking":
				sprite_index = spRegalWarriorAttackC;
				break;
			case "hit":
				sprite_index = spRegalWarriorHitC;
				break;
			case "dying":
				sprite_index = spRegalWarriorDieC;
				break;
		}	
	}
}
else
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spRegalWarriorIdleU;
				break;
			case "walking":
				sprite_index = spRegalWarriorWalkU;
				break;
			case "attacking":
				sprite_index = spRegalWarriorAttackU;
				break;
			case "hit":
				sprite_index = spRegalWarriorHitU;
				break;
			case "dying":
				sprite_index = spRegalWarriorDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spRegalWarriorIdleCU;
				break;
			case "walking":
				sprite_index = spRegalWarriorWalkCU;
				break;
			case "attacking":
				sprite_index = spRegalWarriorAttackCU;
				break;
			case "hit":
				sprite_index = spRegalWarriorHitCU;
				break;
			case "dying":
				sprite_index = spRegalWarriorDieCU;
				break;
		}	
	}
}
