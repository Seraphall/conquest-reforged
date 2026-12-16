// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT1S2(AP){
	draw_sprite(spIconBorderT1, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T1BUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spArcherIcon;
						break;
					case false:
						sprite_index = spArcherIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Archer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Archer", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spCentaurIcon;
						break;
					case false:
						sprite_index = spCentaurIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Centaur", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Centaur", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spZombieIcon;
						break;
					case false:
						sprite_index = spZombieIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Zombie", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Zombie", "BHV"));
				break;
			case "Tower":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spMageIcon;
						break;
					case false:
						sprite_index = spMageIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Mage", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Mage", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spStagIcon;
						break;
					case false:
						sprite_index = spStagIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Stag", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Stag", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spMinionIcon;
						break;
					case false:
						sprite_index = spMinionIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Minion", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Minion", "BHV"));
				break;
			case "Mountain":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spBoltmanIcon;
						break;
					case false:
						sprite_index = spBoltmanIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Boltman", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Boltman", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSlasherIcon;
						break;
					case false:
						sprite_index = spSlasherIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Slasher", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Slasher", "BHV"));
				break;
		}
	}
	else
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spArcherIconU;
						break;
					case false:
						sprite_index = spArcherIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Archer", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Archer", "BHV"));
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spCentaurIconU;
						break;
					case false:
						sprite_index = spCentaurIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Centaur", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Centaur", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spZombieIconU;
						break;
					case false:
						sprite_index = spZombieIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Zombie", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Zombie", "BHV"));
				draw_sprite(spUndyingIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spMageIconU;
						break;
					case false:
						sprite_index = spMageIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Mage", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Mage", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spStagIconU;
						break;
					case false:
						sprite_index = spStagIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Stag", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Stag", "BHV"));
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 65, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spMinionIconU;
						break;
					case false:
						sprite_index = spMinionIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Minion", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Minion", "BHV"));
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spBoltmanIconU;
						break;
					case false:
						sprite_index = spBoltmanIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Boltman", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Boltman", "BHV"));
				draw_sprite(spWoundIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSlasherIconU;
						break;
					case false:
						sprite_index = spSlasherIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Slasher", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Slasher", "BHV"));
				draw_sprite(spWoundIcon, 0, x + 50, y - 20);
				break;
		}	
	}

	draw_self();
}