scTileCheck();
scStatCheck();

if obGameMaster.gameType == "MP"
{
	if pController == obGameMaster.activePlayer { visible = true; }
	else 
	{ 
		visible = false;
		with (obAbsoluteUnit)
		{
			if pController != other.pController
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
	}
}
else
{
	if npc == false { visible = true; }
	else 
	{ 
		visible = false;
		with (obAbsoluteUnit)
		{
			if pController != other.pController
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
	}	
}

if HV <= 0 && dying == false && undying == false
{
	dying = true;
	moving = false;
	state = "dying";
	speed = 0;
	image_index = 0;
	alarm[4] = 20;
	alarm[1] = 120;
	moves = 0;
	attacks = 0;
}
else if HV <= 0 && dying == false && undying == true
{
	var didDie = irandom_range(1, 2);
	if didDie == 1 && deathCount < 1
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snUndying, false, 0); }
		deathCount++;
		BHV = 1;
		HV = 1;
		if tileType == "forest" && moving == false { HV++; }
		else if tileType == "forhills" && moving == false { HV++; }
	}
	else
	{
		dying = true;
		moving = false;
		state = "dying";
		image_index = 0;
		alarm[4] = 20;
		alarm[1] = 120;
		moves = 0;
		attacks = 0;
	}
}

if dying == true && deathRattle == false
{
	deathRattle = true;
	if obGameMaster.sfxVol > 0 
	{ 
		var deathSound = irandom_range(1, 5);
		if deathSound == 1 { audio_play_sound_on(global.SfxEmitter, snDeath1, false, 7); }
		else if deathSound == 2 { audio_play_sound_on(global.SfxEmitter, snDeath2, false, 7); }
		else if deathSound == 3 { audio_play_sound_on(global.SfxEmitter, snDeath3, false, 7); }
		else if deathSound == 4 { audio_play_sound_on(global.SfxEmitter, snDeath4, false, 7); }
		else if deathSound == 5 { audio_play_sound_on(global.SfxEmitter, snDeath5, false, 7); }
	}	
}

if BHV > MHV { BHV = MHV; }

if BAV < 0 { BAV = 0; }

LHV = MHV - HV;

if moving = true
{
	move_towards_point(destX, destY, 1);
	state = "walking";
}

if state != "idle" 
{ 
	obButtonL.canClick = false;
	obButtonL.alarm[0] = 30;
}

if commander == true && comTrig == false
{
	comTrig = true;
	BAV += 2;
	AV += 2;
	BHV += 2;
	HV += 2;
	MHV += 2;
}

if commander == false && pController.command == true && comBuffTrig == false
{
	comBuffTrig = true;
	BAV++;
	AV++;
	BHV++;
	HV++;
	MHV++;
}

if commander == false && pController.command == false && comBuffTrig == true
{
	comBuffTrig = false;
	BAV--;
	AV--;
	BHV--;
	HV--;
	MHV--;
}