///@desc Take Damage
var block = 0;
var blocked = false;
if armored == true
{
	block = irandom_range(1, 3);
	if block != 3 { blocked = true; }
}

if target == true 
{ 	
	if obGameMaster.sfxVol > 0
	{
		if blocked == false
		{
			var hitSound = irandom_range(1, 2);
			if hitSound == 1 { audio_play_sound_on(global.SfxEmitter, snHit1, false, 7); }
			else if hitSound == 2 { audio_play_sound_on(global.SfxEmitter, snHit2, false, 7); }
		}
		else { audio_play_sound_on(global.SfxEmitter, snArmored, false, 7); }
	}
	if blocked == true && dam > 1 { dam--; }
	HV -= dam;
	BHV -= dam;
	if frenzy == true 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFrenzy, false, 7); }
		BAV++;
		AV++; 
	}
	if crippled == true
	{
		
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snCripple, false, 7); }
		crippled = false;
		if BAV > 1 { BAV--; }
		if AV > 1 { AV--; }
	}
	if wounded == true 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snWound, false, 7); }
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
			if hitSound == 1 { audio_play_sound_on(global.SfxEmitter, snHit1, false, 7); }
			else if hitSound == 2 { audio_play_sound_on(global.SfxEmitter, snHit2, false, 7); }
		}
		else { audio_play_sound_on(global.SfxEmitter, snArmored, false, 7); }
	}
	if blocked == true && recoil > 1 { recoil--; }
	HV -= recoil;
	BHV -= recoil;
	if frenzy == true 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFrenzy, false, 7); }
		BAV++;
		AV++; 
	}
	if crippled == true
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snCripple, false, 7); }
		crippled = false;
		BAV--;
		AV--;
	}
	if wounded == true 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snWound, false, 7); }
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