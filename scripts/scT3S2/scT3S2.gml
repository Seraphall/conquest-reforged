// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scT3S2(AP){
	draw_sprite(spIconBorderT3, 0, x, y);
	draw_set_font(fnAudioButtons2);
	if AP.T3BUp == false
	{
		switch (AP.faction)
		{
			case "Empire":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spPaladinIcon;
						break;
					case false:
						sprite_index = spPaladinIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 6);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 6);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spTrollIcon;
						break;
					case false:
						sprite_index = spTrollIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 10);
				break;
			case "Necropolis":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spVampireIcon;
						break;
					case false:
						sprite_index = spVampireIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 10);
				break;
			case "Tower":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spGolemIcon;
						break;
					case false:
						sprite_index = spGolemIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 7);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spTreantIcon;
						break;
					case false:
						sprite_index = spTreantIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 10);
				break;
			case "Inferno":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spIfritIcon;
						break;
					case false:
						sprite_index = spIfritIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 7);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 6);
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spYetiIcon;
						break;
					case false:
						sprite_index = spYetiIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 8);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 6);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDreadfangIcon;
						break;
					case false:
						sprite_index = spDreadfangIconG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 6);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 8);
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
						sprite_index = spPaladinIconU;
						break;
					case false:
						sprite_index = spPaladinIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 6);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 6);
				draw_sprite(spHealerIcon, 0, x + 50, y - 20);
				break;
			case "Clan":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spTrollIconU;
						break;
					case false:
						sprite_index = spTrollIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 10);
				draw_sprite(spFrenzyIcon, 0, x + 50, y - 20);
				break;
			case "Necropolis":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spVampireIconU;
						break;
					case false:
						sprite_index = spVampireIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 10);
				draw_sprite(spVampirismIcon, 0, x + 50, y - 20);
				break;
			case "Tower":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spGolemIconU;
						break;
					case false:
						sprite_index = spGolemIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 7);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				draw_sprite(spMoveIcon, 0, x + 50, y - 20);
				break;
			case "Faeland":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spTreantIconU;
						break;
					case false:
						sprite_index = spTreantIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 5);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 10);
				draw_sprite(spSlowIcon, 0, x + 50, y - 20);
				break;
			case "Inferno":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spIfritIconU;
						break;
					case false:
						sprite_index = spIfritIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 7);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 6);
				draw_sprite(spFlyingIcon, 0, x + 50, y - 20);
				draw_sprite(spWoundIcon, 0, x + 50, y - 20);
				break;
			case "Mountain":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spYetiIconU;
						break;
					case false:
						sprite_index = spYetiIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 8);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 6);
				draw_sprite(spCrippleIcon, 0, x + 50, y - 20);
				break;
			case "Ziggurat":
				switch (AP.enAv >= 5 && AP.T3Count < AP.T3Cap)
				{
					case true:
						sprite_index = spDreadfangIconU;
						break;
					case false:
						sprite_index = spDreadfangIconUG;
						break;
				}
				draw_sprite(spAttackIcon, 0, x - 50, y + 20);
				scDrawText(x - 50, y + 10, 6);
				draw_sprite(spHealthIcon, 0, x + 50, y + 20);
				scDrawText(x + 50, y + 10, 8);
				draw_sprite(spArmoredIcon, 0, x + 50, y - 20);
				break;
		}
	}

	draw_self();
}