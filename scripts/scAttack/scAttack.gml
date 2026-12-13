function scAttack(attacker){
	//Set base damage based on the unit's tier, then determine damage
	if attacker.npc == true { attacker.battler = true; }
	switch (attacker.Tier)
	{
		case 1:
			if attacker.upTrig == false { dam = irandom_range(1, attacker.AV); }
			else { dam = irandom_range(2, attacker.AV); }
		break;
		
		case 2:
			if attacker.upTrig == false { dam = irandom_range(2, attacker.AV); }
			else { dam = irandom_range(3, attacker.AV); }
		break;
		
		case 3:
			if attacker.upTrig == false { dam = irandom_range(3, attacker.AV); }
			else { dam = irandom_range(4, attacker.AV); }
		break;
	}
	attackerDist = distance_to_object(attacker);
	if attacker.ranged == false
	{
		if attackerDist <= 55
		{
			if obGameMaster.sfxVol > 0
			{
				var atkSound = irandom_range(1, 3);
				switch (atkSound)
				{
					case 1:
						audio_play_sound_on(global.SfxEmitter, snAttack1, false, 7);
					break;
					
					case 2:
						audio_play_sound_on(global.SfxEmitter, snAttack2, false, 7);
					break;
					
					case 3:
						audio_play_sound_on(global.SfxEmitter, snAttack3, false, 7);
					break;
				}
			}
			if attacker.name == "Treant" 
			{ 
				if attacker.upTrig == false 
				{ 
					if attacker.commander == false
					{
						var roots = instance_create_depth(x, y, -9000, obRoots);
						if attacker.pController == obPlayer2 
						{ 
							with (roots) { image_xscale = -1; }
						}
					}
					else
					{
						var roots = instance_create_depth(x, y, -9000, obRootsC);
						if attacker.pController == obPlayer2 
						{ 
							with (roots) { image_xscale = -1; }
						}	
					}
				}
				else 
				{ 
					if attacker.commander == false
					{
						var roots = instance_create_depth(x, y, -9000, obRootsU);
						if attacker.pController == obPlayer2 
						{ 
							with (roots) { image_xscale = -1; }
						}
					}
					else
					{
						var roots = instance_create_depth(x, y, -9000, obRootsCU);
						if attacker.pController == obPlayer2 
						{ 
							with (roots) { image_xscale = -1; }
						}	
					}
				}
			}
			target = true;
			attacker.attacks -= 1;
			attacker.state = "attacking";
			attacker.image_index = 0;
			if attacker.energyDrain == true 
			{ 
				if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snEnergyDrain, false, 0); }
				pController.enAv--; 
			}
			if ranged == false
			{
				if obGameMaster.sfxVol > 0
				{
					var atkSound = irandom_range(1, 3);
					switch (atkSound)
					{
						case 1:
							audio_play_sound_on(global.SfxEmitter, snAttack1, false, 7);
						break;
					
						case 2:
							audio_play_sound_on(global.SfxEmitter, snAttack2, false, 7);
						break;
					
						case 3:
							audio_play_sound_on(global.SfxEmitter, snAttack3, false, 7);
						break;
					}
				}
				if name == "Treant" 
				{ 
					if upTrig == false 
					{ 
						if commander == false
						{
							var roots = instance_create_depth(attacker.x, attacker.y, -9000, obRoots);
							if pController == obPlayer2 
							{ 
								with (roots) { image_xscale = -1; }
							}
						}
						else
						{
							var roots = instance_create_depth(attacker.x, attacker.y, -9000, obRootsC);
							if pController == obPlayer2 
							{ 
								with (roots) { image_xscale = -1; }
							}	
						}
					}
					else 
					{ 
						if commander == false
						{
							var roots = instance_create_depth(attacker.x, attacker.y, -9000, obRootsU);
							if pController == obPlayer2 
							{ 
								with (roots) { image_xscale = -1; }
							}
						}
						else
						{
							var roots = instance_create_depth(attacker.x, attacker.y, -9000, obRootsCU);
							if pController == obPlayer2 
							{ 
								with (roots) { image_xscale = -1; }
							}	
						}
					}
				}
				if slow == true && attacker.moves > 0 
				{ 
					if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 0); }
					attacker.moves--; 
				}
				else if slow == true && attacker.moves == 0 
				{ 
					if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 0); }
					attacker.slowed++; 
				}
				if cripple == true { attacker.crippled = true; }
				if wound == true { attacker.wounded = true; }
				if energyDrain == true 
				{ 
					if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snEnergyDrain, false, 0); }
					attacker.pController.enAv--;
				}
				attacker.alarm[3] = 30;
				attacker.alarm[2] = 60;
				switch (Tier)
				{
					case 1:
						if upTrig == false { attacker.recoil = irandom_range(1, AV); }
						else { attacker.recoil = irandom_range(2, AV); }
						if vampirism == true 
						{ 
							var bite = irandom_range(1, 2);
							if bite == 1
							{
								if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
								BHV += 2;
								HV += 2;
								if HV > MHV
								{
									if tileType != "forest" && tileType != "forhills" { HV = MHV; }
									else { HV = (MHV + 1); }
								}
							}
						}
						break;
					case 2:
						if upTrig == false { attacker.recoil = irandom_range(2, AV); }
						else { attacker.recoil = irandom_range(3, AV); }
						if vampirism == true 
						{ 
							var bite = irandom_range(1, 2);
							if bite == 1
							{
								if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
								BHV += 2;
								HV += 2;
								if HV > MHV
								{
									if tileType != "forest" && tileType != "forhills" { HV = MHV; }
									else { HV = (MHV + 1); }
								}
							}
						}
						break;
					case 3:
						if upTrig == false { attacker.recoil = irandom_range(3, AV); }
						else { attacker.recoil = irandom_range(4, AV); }
						if vampirism == true 
						{ 
							var bite = irandom_range(1, 2);
							if bite == 1
							{
								if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
								BHV += 2;
								HV += 2;
								if HV > MHV
								{
									if tileType != "forest" && tileType != "forhills" { HV = MHV; }
									else { HV = (MHV + 1); }
								}
							}
						}
						break;
				}
				state = "attacking";
				image_index = 0;
				if attacker.slow == true 
				{ 
					if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 7); }
					slowed++; 
				}
				if attacker.cripple == true { crippled = true; }
				if attacker.wound == true { wounded = true; }
				alarm[3] = 30;
				alarm[2] = 60;
				if attacker.vampirism == true 
				{ 
					var bite = irandom_range(1, 2);
					if bite == 1
					{
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
						attacker.BHV += 2;
						attacker.HV += 2;
						if attacker.HV > attacker.MHV
						{
							if attacker.tileType != "forest" && attacker.tileType != "forhills" { attacker.HV = attacker.MHV; }
							else { attacker.HV = (attacker.MHV + 1); }
						}
					}
				}
				
			}
			else
			{
				attacker.alarm[5] = 30;
				attacker.alarm[7] = 90;
				state = "hit";
				image_index = 0;
				if attacker.slow == true 
				{ 
					if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 7); }
					slowed++; 
				}
				if attacker.cripple == true { crippled = true; }
				if attacker.wound == true { wounded = true; }
				alarm[5] = 30;
				alarm[2] = 60;
				if attacker.vampirism == true 
				{ 
					var bite = irandom_range(1, 2);
					if bite == 1
					{
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
						attacker.BHV += 2;
						attacker.HV += 2;
						if attacker.HV > attacker.MHV
						{
							if attacker.tileType != "forest" && attacker.tileType != "forhills" { attacker.HV = attacker.MHV; }
							else { attacker.HV = (attacker.MHV + 1); }
						}
					}
				}
			}	
		}
	}
	else
	{
		if attacker.name == "Spider" && attacker.upTrig == false
		{
			if attackerDist > 55 && attackerDist <= 140 && attacker.tile != "D"
			{
				if obGameMaster.sfxVol > 0
				{
					var atkSound = irandom_range(1, 3);
					switch (atkSound)
					{
						case 1:
							audio_play_sound_on(global.SfxEmitter, snAttack1, false, 7);
						break;
					
						case 2:
							audio_play_sound_on(global.SfxEmitter, snAttack2, false, 7);
						break;
					
						case 3:
							audio_play_sound_on(global.SfxEmitter, snAttack3, false, 7);
						break;
					}
				}
				target = true;
				attacker.attacks -= 1;
				attacker.moves = 0;
				attacker.state = "attacking";
				attacker.image_index = 0;
				if ranged == true
				{
					if obGameMaster.sfxVol > 0
					{
						var atkSound = irandom_range(1, 3);
						switch (atkSound)
						{
							case 1:
								audio_play_sound_on(global.SfxEmitter, snAttack1, false, 7);
							break;
					
							case 2:
								audio_play_sound_on(global.SfxEmitter, snAttack2, false, 7);
							break;
					
							case 3:
								audio_play_sound_on(global.SfxEmitter, snAttack3, false, 7);
							break;
						}
					}
					if slow == true && attacker.moves > 0 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 0); }
						attacker.moves--; 
					}
					else if slow == true && attacker.moves == 0 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 0); }
						attacker.slowed++; 
					}
					if cripple == true { attacker.crippled = true; }
					if wound == true { attacker.wounded = true; }
					attacker.alarm[3] = 30;
					attacker.alarm[2] = 60;
					switch (Tier)
					{
						case 1:
							if upTrig == false { attacker.recoil = irandom_range(1, AV); }
							else { attacker.recoil = irandom_range(2, AV); }
							if vampirism == true 
							{ 
								var bite = irandom_range(1, 2);
								if bite == 1
								{
									if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
									BHV += 2;
									HV += 2;
									if HV > MHV
									{
										if tileType != "forest" && tileType != "forhills" { HV = MHV; }
										else { HV = (MHV + 1); }
									}
								}
							}
							break;
						case 2:
							if upTrig == false { attacker.recoil = irandom_range(2, AV); }
							else { attacker.recoil = irandom_range(3, AV); }
							if vampirism == true 
							{ 
								var bite = irandom_range(1, 2);
								if bite == 1
								{
									if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
									BHV += 2;
									HV += 2;
									if HV > MHV
									{
										if tileType != "forest" && tileType != "forhills" { HV = MHV; }
										else { HV = (MHV + 1); }
									}
								}
							}
							break;
						case 3:
							if upTrig == false { attacker.recoil = irandom_range(3, AV); }
							else { attacker.recoil = irandom_range(4, AV); }
							if vampirism == true 
							{ 
								var bite = irandom_range(1, 2);
								if bite == 1
								{
									if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
									BHV += 2;
									HV += 2;
									if HV > MHV
									{
										if tileType != "forest" && tileType != "forhills" { HV = MHV; }
										else { HV = (MHV + 1); }
									}
								}
							}
							break;
					}
					state = "attacking";
					image_index = 0;
					if attacker.slow == true 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 7); }
						slowed++; 
					}
					if attacker.cripple == true { crippled = true; }
					if attacker.wound == true { wounded = true; }
					alarm[3] = 30;
					alarm[2] = 60;
					if attacker.vampirism == true 
					{ 
						var bite = irandom_range(1, 2);
						if bite == 1
						{
							if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
							attacker.BHV += 2;
							attacker.HV += 2;
							if attacker.HV > attacker.MHV
							{
								if attacker.tileType != "forest" && attacker.tileType != "forhills" { attacker.HV = attacker.MHV; }
								else { attacker.HV = (attacker.MHV + 1); }
							}
						}
					}
				}
				else
				{
					attacker.alarm[5] = 30;
					attacker.alarm[7] = 90;
					state = "hit";
					image_index = 0;
					if attacker.slow == true 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 7); }
						slowed++; 
					}
					if attacker.cripple == true { crippled = true; }
					if attacker.wound == true { wounded = true; }
					alarm[5] = 30;
					alarm[2] = 60;
					if attacker.vampirism == true 
					{ 
						var bite = irandom_range(1, 2);
						if bite == 1
						{
							if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
							attacker.BHV += 2;
							attacker.HV += 2;
							if attacker.HV > attacker.MHV
							{
								if attacker.tileType != "forest" && attacker.tileType != "forhills" { attacker.HV = attacker.MHV; }
								else { attacker.HV = (attacker.MHV + 1); }
							}
						}
					}
				}	
			}	
		}
		else
		{
			if attackerDist > 55 && attackerDist <= 130 && attacker.tile != "D"
			{
				if obGameMaster.sfxVol > 0
				{
					var atkSound = irandom_range(1, 3);
					switch (atkSound)
					{
						case 1:
							audio_play_sound_on(global.SfxEmitter, snAttack1, false, 7);
						break;
					
						case 2:
							audio_play_sound_on(global.SfxEmitter, snAttack2, false, 7);
						break;
					
						case 3:
							audio_play_sound_on(global.SfxEmitter, snAttack3, false, 7);
						break;
					}
				}
				target = true;
				attacker.attacks -= 1;
				attacker.moves = 0;
				attacker.state = "attacking";
				attacker.image_index = 0;
				if ranged == true
				{
					if obGameMaster.sfxVol > 0
					{
						var atkSound = irandom_range(1, 3);
						switch (atkSound)
						{
							case 1:
								audio_play_sound_on(global.SfxEmitter, snAttack1, false, 7);
							break;
					
							case 2:
								audio_play_sound_on(global.SfxEmitter, snAttack2, false, 7);
							break;
					
							case 3:
								audio_play_sound_on(global.SfxEmitter, snAttack3, false, 7);
							break;
						}
					}
					if slow == true && attacker.moves > 0 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 0); }
						attacker.moves--; 
					}
					else if slow == true && attacker.moves == 0 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 0); }
						attacker.slowed = true; 
					}
					if cripple == true { attacker.crippled = true; }
					if wound == true { attacker.wounded = true; }
					attacker.alarm[3] = 30;
					attacker.alarm[2] = 60;
					switch (Tier)
					{
						case 1:
							if upTrig == false { attacker.recoil = irandom_range(1, AV); }
							else { attacker.recoil = irandom_range(2, AV); }
							if vampirism == true 
							{ 
								var bite = irandom_range(1, 2);
								if bite == 1
								{
									if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
									BHV += 2;
									HV += 2;
									if HV > MHV
									{
										if tileType != "forest" && tileType != "forhills" { HV = MHV; }
										else { HV = (MHV + 1); }
									}
								}
							}
							break;
						case 2:
							if upTrig == false { attacker.recoil = irandom_range(2, AV); }
							else { attacker.recoil = irandom_range(3, AV); }
							if vampirism == true 
							{ 
								var bite = irandom_range(1, 2);
								if bite == 1
								{
									if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
									BHV += 2;
									HV += 2;
									if HV > MHV
									{
										if tileType != "forest" && tileType != "forhills" { HV = MHV; }
										else { HV = (MHV + 1); }
									}
								}
							}
							break;
						case 3:
							if upTrig == false { attacker.recoil = irandom_range(3, AV); }
							else { attacker.recoil = irandom_range(4, AV); }
							if vampirism == true 
							{ 
								var bite = irandom_range(1, 2);
								if bite == 1
								{
									if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
									BHV += 2;
									HV += 2;
									if HV > MHV
									{
										if tileType != "forest" && tileType != "forhills" { HV = MHV; }
										else { HV = (MHV + 1); }
									}
								}
							}
							break;
					}
					state = "attacking";
					image_index = 0;
					if attacker.slow == true 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 7); }
						slowed = true; 
					}
					if attacker.cripple == true { crippled = true; }
					if attacker.wound == true { wounded = true; }
					alarm[3] = 30;
					alarm[2] = 60;
					if attacker.vampirism == true 
					{ 
						var bite = irandom_range(1, 2);
						if bite == 1
						{
							if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
							attacker.BHV += 2;
							attacker.HV += 2;
							if attacker.HV > attacker.MHV
							{
								if attacker.tileType != "forest" && attacker.tileType != "forhills" { attacker.HV = attacker.MHV; }
								else { attacker.HV = (attacker.MHV + 1); }
							}
						}
					}
				}
				else
				{
					attacker.alarm[5] = 30;
					attacker.alarm[7] = 90;
					state = "hit";
					image_index = 0;
					if attacker.slow == true 
					{ 
						if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSlow, false, 7); }
						slowed = true; 
					}
					if attacker.cripple == true { crippled = true; }
					if attacker.wound == true { wounded = true; }
					alarm[5] = 30;
					alarm[2] = 60;
					if attacker.vampirism == true 
					{ 
						var bite = irandom_range(1, 2);
						if bite == 1
						{
							if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snVampirism, false, 0); }
							attacker.BHV += 2;
							attacker.HV += 2;
							if attacker.HV > attacker.MHV
							{
								if attacker.tileType != "forest" && attacker.tileType != "forhills" { attacker.HV = attacker.MHV; }
								else { attacker.HV = (attacker.MHV + 1); }
							}
						}
					}
				}	
			}	
		}	
	}
}