// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT1S1(AP){
	draw_sprite(spEnergyIcon, 0, x + 2, y - 50)
	draw_sprite(spIconBorderT1, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T1AUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spPikemanIcon;
						break;
					case false:
						sprite_index = spPikemanIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Pikeman", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Pikeman", "BHV"));
				break;
			case "Clan":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spGoblinIcon;
						break;
					case false:
						sprite_index = spGoblinIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Goblin", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Goblin", "BHV"));
				break;
			case "Necropolis":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSkeletonIcon;
						break;
					case false:
						sprite_index = spSkeletonIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Skeleton", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Skeleton", "BHV"));
				break;
			case "Tower":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spGremlinIcon;
						break;
					case false:
						sprite_index = spGremlinIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Gremlin", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Gremlin", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spPixieIcon;
						break;
					case false:
						sprite_index = spPixieIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Pixie", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Pixie", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spImpIcon;
						break;
					case false:
						sprite_index = spImpIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Imp", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Imp", "BHV"));
				break;
			case "Mountain":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spMinerIcon;
						break;
					case false:
						sprite_index = spMinerIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Miner", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Miner", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spShooterIcon;
						break;
					case false:
						sprite_index = spShooterIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Shooter", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Shooter", "BHV"));
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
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
						sprite_index = spPikemanIconU;
						break;
					case false:
						sprite_index = spPikemanIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Pikeman", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Pikeman", "BHV"));
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spGoblinIconU;
						break;
					case false:
						sprite_index = spGoblinIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Goblin", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Goblin", "BHV"));
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSkeletonIconU;
						break;
					case false:
						sprite_index = spSkeletonIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Skeleton", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Skeleton", "BHV"));
				draw_sprite(spRecycleIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spGremlinIconU;
						break;
					case false:
						sprite_index = spGremlinIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Gremlin", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Gremlin", "BHV"));
				draw_sprite(spWoundIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spPixieIconU;
						break;
					case false:
						sprite_index = spPixieIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Pixie", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Pixie", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spImpIconU;
						break;
					case false:
						sprite_index = spImpIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Imp", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Imp", "BHV"));
				draw_sprite(spFrenzyIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spMinerIconU;
						break;
					case false:
						sprite_index = spMinerIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Miner", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Miner", "BHV"));
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spSlowIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spShooterIconU;
						break;
					case false:
						sprite_index = spShooterIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, scUnitStat("Shooter", "BAV"));
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, scUnitStat("Shooter", "BHV"));
				draw_sprite(spCrippleIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
		}
	}

	draw_self();
}