// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT1S3(AP){
	draw_sprite(spIconBorderT1, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T1CUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSwordsmanIcon;
						break;
					case false:
						sprite_index = spSwordsmanIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 3);
				break;
			case "Clan":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spHarpyIcon;
						break;
					case false:
						sprite_index = spHarpyIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 2);
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSpiderIcon;
						break;
					case false:
						sprite_index = spSpiderIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 3);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spGargoyleIcon;
						break;
					case false:
						sprite_index = spGargoyleIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 2);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 2);
				break;
			case "Faeland":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spHalflingIcon;
						break;
					case false:
						sprite_index = spHalflingIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 3);
				break;
			case "Inferno":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spDarkhoundIcon;
						break;
					case false:
						sprite_index = spDarkhoundIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 2);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 1);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSpearmanIcon;
						break;
					case false:
						sprite_index = spSpearmanIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 2);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 2);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spWurmIcon;
						break;
					case false:
						sprite_index = spWurmIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 1);
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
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
						sprite_index = spSwordsmanIconU;
						break;
					case false:
						sprite_index = spSwordsmanIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 3);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spHarpyIconU;
						break;
					case false:
						sprite_index = spHarpyIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 2);
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSpiderIconU;
						break;
					case false:
						sprite_index = spSpiderIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 3);
				draw_sprite(spSlowIcon, 0, x + 50, y - 20);
				draw_sprite(spRangedIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spGargoyleIconU;
						break;
					case false:
						sprite_index = spGargoyleIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 2);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 2);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spHalflingIconU;
						break;
					case false:
						sprite_index = spHalflingIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 3);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spDarkhoundIconU;
						break;
					case false:
						sprite_index = spDarkhoundIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 2);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 1);
				draw_sprite(spWoundIcon, 0, x + 60, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spSpearmanIconU;
						break;
					case false:
						sprite_index = spSpearmanIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 2);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 2);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 1 && AP.T1Count < AP.T1Cap)
				{
					case true:
						sprite_index = spWurmIconU;
						break;
					case false:
						sprite_index = spWurmIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 1);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 1);
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spDoubleStrikeIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 60, y - 20);
				break;
		}
	}

	draw_self();
}