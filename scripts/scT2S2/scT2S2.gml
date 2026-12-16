// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT2S2(AP){
	draw_sprite(spIconBorderT2, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T2BUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spMonkIcon;
						break;
					case false:
						sprite_index = spMonkIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Monk", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Monk", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spShamanIcon;
						break;
					case false:
						sprite_index = spShamanIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Shaman", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Shaman", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spGhostIcon;
						break;
					case false:
						sprite_index = spGhostIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Ghost", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Ghost", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spRegalWarriorIcon;
						break;
					case false:
						sprite_index = spRegalWarriorIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Bladedancer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Bladedancer", "BHV"));
				break;
			case "Faeland":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spSatyrIcon;
						break;
					case false:
						sprite_index = spSatyrIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Satyr", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Satyr", "BHV"));
				break;
			case "Inferno":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spFiendIcon;
						break;
					case false:
						sprite_index = spFiendIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Fiend", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Fiend", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spWizardIcon;
						break;
					case false:
						sprite_index = spWizardIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Wizard", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Wizard", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spStalkerIcon;
						break;
					case false:
						sprite_index = spStalkerIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Stalker", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Stalker", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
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
						sprite_index = spMonkIconU;
						break;
					case false:
						sprite_index = spMonkIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Monk", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Monk", "BHV"));
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spShamanIconU;
						break;
					case false:
						sprite_index = spShamanIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Shaman", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Shaman", "BHV"));
				draw_sprite(spHealerIconEn, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spGhostIconU;
						break;
					case false:
						sprite_index = spGhostIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Ghost", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Ghost", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spUndyingIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spRegalWarriorIconU;
						break;
					case false:
						sprite_index = spRegalWarriorIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Bladedancer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Bladedancer", "BHV"));
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spSatyrIconU;
						break;
					case false:
						sprite_index = spSatyrIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Satyr", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Satyr", "BHV"));
				draw_sprite(spEnergyIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spFiendIconU;
						break;
					case false:
						sprite_index = spFiendIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Fiend", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Fiend", "BHV"));
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spWizardIconU;
						break;
					case false:
						sprite_index = spWizardIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Wizard", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Wizard", "BHV"));
				draw_sprite(spEnergyIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 3 && AP.T2Count < AP.T2Cap)
				{
					case true:
						sprite_index = spStalkerIconU;
						break;
					case false:
						sprite_index = spStalkerIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Stalker", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Stalker", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				draw_sprite(spSlowIcon, 0, x + 65, y - 20);
				break;
		}
	}


	draw_self();
}