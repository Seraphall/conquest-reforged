//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWizardIdle;
				break;
			case "walking":
				sprite_index = spWizardWalk;
				break;
			case "attacking":
				sprite_index = spWizardAttack;
				break;
			case "hit":
				sprite_index = spWizardHit;
				break;
			case "dying":
				sprite_index = spWizardDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWizardIdleC;
				break;
			case "walking":
				sprite_index = spWizardWalkC;
				break;
			case "attacking":
				sprite_index = spWizardAttackC;
				break;
			case "hit":
				sprite_index = spWizardHitC;
				break;
			case "dying":
				sprite_index = spWizardDieC;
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
				sprite_index = spWizardIdleU;
				break;
			case "walking":
				sprite_index = spWizardWalkU;
				break;
			case "attacking":
				sprite_index = spWizardAttackU;
				break;
			case "hit":
				sprite_index = spWizardHitU;
				break;
			case "dying":
				sprite_index = spWizardDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWizardIdleCU;
				break;
			case "walking":
				sprite_index = spWizardWalkCU;
				break;
			case "attacking":
				sprite_index = spWizardAttackCU;
				break;
			case "hit":
				sprite_index = spWizardHitCU;
				break;
			case "dying":
				sprite_index = spWizardDieCU;
				break;
		}	
	}
}
