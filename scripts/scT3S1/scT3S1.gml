// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT3S1(AP){
	draw_sprite(spEnergyIcon, 0, x - 18, y - 50);
	draw_sprite(spEnergyIcon, 0, x + 2, y - 50);
	draw_sprite(spEnergyIcon, 0, x + 22, y - 50);
	draw_sprite(spEnergyIcon, 0, x - 8, y - 70);
	draw_sprite(spEnergyIcon, 0, x + 12, y - 70);
	draw_sprite(spIconBorderT3, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T3AUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spGriffinIcon;
						break;
					case false:
						sprite_index = spGriffinIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Griffin", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Griffin", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spOgreIcon;
						break;
					case false:
						sprite_index = spOgreIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Ogre", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Ogre", "BHV"));
				break;
			case "Necropolis":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDeathKnightIcon;
						break;
					case false:
						sprite_index = spDeathKnightIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Darkrider", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Darkrider", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spTitanIcon;
						break;
					case false:
						sprite_index = spTitanIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Titan", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Titan", "BHV"));
				draw_sprite(spEnergyIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDruidIcon;
						break;
					case false:
						sprite_index = spDruidIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Druid", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Druid", "BHV"));
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDaemonIcon;
						break;
					case false:
						sprite_index = spDaemonIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Daemon", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Daemon", "BHV"));
				break;
			case "Mountain":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spBearRiderIcon;
						break;
					case false:
						sprite_index = spBearRiderIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Bear Rider", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Bear Rider", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spSlitherfangIcon;
						break;
					case false:
						sprite_index = spSlitherfangIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Slitherfang", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Slitherfang", "BHV"));
				break;
		}
	}
	else
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spGriffinIconU;
						break;
					case false:
						sprite_index = spGriffinIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Griffin", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Griffin", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spOgreIconU;
						break;
					case false:
						sprite_index = spOgreIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Ogre", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Ogre", "BHV"));
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDeathKnightIconU;
						break;
					case false:
						sprite_index = spDeathKnightIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Darkrider", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Darkrider", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				draw_sprite(spCrippleIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spTitanIconU;
						break;
					case false:
						sprite_index = spTitanIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Titan", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Titan", "BHV"));
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				draw_sprite(spEnergyIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDruidIconU;
						break;
					case false:
						sprite_index = spDruidIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Druid", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Druid", "BHV"));
				draw_sprite(spHealerIconEn, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDaemonIconU;
						break;
					case false:
						sprite_index = spDaemonIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Daemon", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Daemon", "BHV"));
				draw_sprite(spFrenzyIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spBearRiderIconU;
						break;
					case false:
						sprite_index = spBearRiderIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Bear Rider", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Bear Rider", "BHV"));
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spSlitherfangIconU;
						break;
					case false:
						sprite_index = spSlitherfangIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Slitherfang", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Slitherfang", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
		}
	}
	draw_self();
}