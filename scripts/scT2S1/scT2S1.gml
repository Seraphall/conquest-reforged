// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT2S1(AP){
	draw_sprite(spEnergyIcon, 0, x - 18, y - 50);
	draw_sprite(spEnergyIcon, 0, x + 2, y - 50);
	draw_sprite(spEnergyIcon, 0, x + 22, y - 50);
	draw_sprite(spIconBorderT2, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T2AUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spCavalierIcon;
						break;
					case false:
						sprite_index = spCavalierIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Cavalier", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Cavalier", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spWolfRiderIcon;
						break;
					case false:
						sprite_index = spWolfRiderIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Raider", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Raider", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spNecromancerIcon;
						break;
					case false:
						sprite_index = spNecromancerIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Necromancer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Necromancer", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spDjinnIcon;
						break;
					case false:
						sprite_index = spDjinnIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Djinn", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Djinn", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spHunterIcon;
						break;
					case false:
						sprite_index = spHunterIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Hunter", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Hunter", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spGogIcon;
						break;
					case false:
						sprite_index = spGogIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Gog", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Gog", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spStagSlayerIcon;
						break;
					case false:
						sprite_index = spStagSlayerIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Stagbane", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Stagbane", "BHV"));
				break;
			case "Ziggurat":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spMancerIcon;
						break;
					case false:
						sprite_index = spMancerIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Mancer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Mancer", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
		}
	}
	else
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spCavalierIconU;
						break;
					case false:
						sprite_index = spCavalierIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Cavalier", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Cavalier", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 65, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spWolfRiderIconU;
						break;
					case false:
						sprite_index = spWolfRiderIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Raider", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Raider", "BHV"));
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spNecromancerIconU;
						break;
					case false:
						sprite_index = spNecromancerIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Necromancer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Necromancer", "BHV"));
				draw_sprite(spCrippleIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spDjinnIconU;
						break;
					case false:
						sprite_index = spDjinnIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Djinn", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Djinn", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spHunterIconU;
						break;
					case false:
						sprite_index = spHunterIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Hunter", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Hunter", "BHV"));
				draw_sprite(spSlowIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spGogIconU;
						break;
					case false:
						sprite_index = spGogIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Gog", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Gog", "BHV"));
				draw_sprite(spFrenzyIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spStagSlayerIconU;
						break;
					case false:
						sprite_index = spStagSlayerIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Stagbane", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Stagbane", "BHV"));
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spMancerIconU;
						break;
					case false:
						sprite_index = spMancerIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Mancer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Mancer", "BHV"));
				draw_sprite(spEnergyIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
		}
	}
	draw_self();
}