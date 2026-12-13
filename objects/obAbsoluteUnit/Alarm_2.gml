///@desc Take Damage
var block = 0;
var blocked = false;
if armored == true
{
	block = scRoll(1, 3);
	if block != 3 { blocked = true; }
}

if target == true 
{ 	
	if obGameMaster.sfxVol > 0
	{
		if blocked == false
		{
			var hitSound = irandom_range(1, 2);
			if hitSound == 1 { sfx(snHit1); }
			else if hitSound == 2 { sfx(snHit2); }
		}
		else { sfx(snArmored); }
	}
	if blocked == true && dam > 1 { dam--; }
	HV -= dam;
	BHV -= dam;
	if frenzy == true 
	{ 
		sfx(snFrenzy);
		BAV++;
		AV++; 
	}
	if crippled == true
	{
		
		sfx(snCripple);
		crippled = false;
		if BAV > 1 { BAV--; }
		if AV > 1 { AV--; }
	}
	if wounded == true 
	{ 
		sfx(snWound);
		wounded = false;
		MHV--;
	}
	dam = 0;
	alarm[7] = 30;
}
else
{
	if obGameMaster.sfxVol > 0
	{
		if blocked == false
		{
			var hitSound = irandom_range(1, 2);
			if hitSound == 1 { sfx(snHit1); }
			else if hitSound == 2 { sfx(snHit2); }
		}
		else { sfx(snArmored); }
	}
	if blocked == true && recoil > 1 { recoil--; }
	HV -= recoil;
	BHV -= recoil;
	if frenzy == true 
	{ 
		sfx(snFrenzy);
		BAV++;
		AV++; 
	}
	if crippled == true
	{
		sfx(snCripple);
		crippled = false;
		//Same rule as a crippled defender: never below 1
		if BAV > 1 { BAV--; }
		if AV > 1 { AV--; }
	}
	if wounded == true 
	{ 
		sfx(snWound);
		wounded = false;
		MHV--;
		if recoil == 0
		{
			BHV--;
			HV--;
		}
	}
	recoil = 0;
	if npc == true { alarm[7] = 30; }
}
attacked = false;