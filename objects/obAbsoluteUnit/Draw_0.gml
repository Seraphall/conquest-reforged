//If Player Controller is Player 2, flip sprite
if pController == obPlayer2 { image_xscale = -1; }

//Draw Self
draw_self();

//*DEBUG* - Check terrain variable of occupied tile
//draw_text(x, y, tileType);

//*DEBUG* - Check unit distances in relation to selected unit
/*if obGameMaster.activePlayer.selectedUnit != noone
{
	obDist = distance_to_object(obGameMaster.activePlayer.selectedUnit);
	draw_text(x, y, obDist);
}*/

draw_set_font(fnAudioButtons2);

//If Selected is true, draw "selected" arrow
if selected == true
{ 	
	if attacks > 0 //Green for "can attack"
	{
		draw_sprite(spSelectedUnit, 0, x, y);
	}
	else //Red for "can't attack"
	{
		draw_sprite(spSelectedUnitNoAttack, 0, x, y);	
	}
	
	//Draw AV
	if commander == false { draw_sprite(spAttackIcon, 0, x - 15, y + 35); }
	else { draw_sprite(spCommander, 0, x - 15, y + 35); }
	if AV == BAV
	{
		if pController.command == false { draw_text(x - 15, y + 25, AV); }
		else
		{
			if commander == true
			{
				draw_set_color($32F1FF); //Gold
				draw_text(x - 15, y + 25, AV);
				draw_set_color(c_white);
			}
			else
			{
				draw_set_color($FFF765); //Blue Lite
				draw_text(x - 15, y + 25, AV);
				draw_set_color(c_white);
			}
		}
	}
	else if AV > BAV
	{
		if commander == false
		{
			draw_set_color($54FF00); //Green
			draw_text(x - 15, y + 25, AV);
			draw_set_color(c_white);
		}
		else
		{
			draw_set_color($F0AE00); //Blue
			draw_text(x - 15, y + 25, AV);
			draw_set_color(c_white);
		}
	}
	else if AV < BAV
	{
		draw_set_color($1811FF); //Red
		draw_text(x - 15, y + 25, AV);
		draw_set_color(c_white);
	}

	//Draw HV
	if commander == false { draw_sprite(spHealthIcon, 0, x + 15, y + 35); }
	else { draw_sprite(spCommanderHealth, 0, x + 15, y + 35); }
	if HV == BHV
	{
		if pController.command == false { draw_text(x + 15, y + 25, HV); }
		else
		{
			if commander == true
			{
				draw_set_color($32F1FF); //Gold
				draw_text(x + 15, y + 25, HV);
				draw_set_color(c_white);
			}
			else
			{
				draw_set_color($FFF765); //Blue Lite
				draw_text(x + 15, y + 25, HV);
				draw_set_color(c_white);
			}
		}
	}
	else if HV > BHV
	{
		if commander == false
		{
			draw_set_color($54FF00); //Green
			draw_text(x + 15, y + 25, HV);
			draw_set_color(c_white);
		}
		else
		{
			draw_set_color($F0AE00); //Blue
			draw_text(x + 15, y + 25, HV);
			draw_set_color(c_white);
		}
	}
	else if HV < BHV
	{
		draw_set_color(c_black);
		draw_text(x + 15, y + 25, HV);
		draw_set_color(c_white);
	}
	if armored == true { draw_sprite(spArmoredIcon, 0, x + 30, y + 5); }
	if flying == true { draw_sprite(spFlyingIcon, 0, x + 30, y + 5); }
	if slow == true { draw_sprite(spSlowIcon, 0, x + 30, y + 5); }
	if cripple == true { draw_sprite(spCrippleIcon, 0, x + 30, y + 5); }
	if wound == true { draw_sprite(spWoundIcon, 0, x + 30, y + 5); }
	if frenzy == true { draw_sprite(spFrenzyIcon, 0, x + 30, y + 5); }
	if doubleStrike == true && attacks > 1 { draw_sprite(spDoubleStrikeIcon, 0, x + 30, y + 5); }
	if vampirism == true { draw_sprite(spVampirismIcon, 0, x + 30, y + 5); }
	if recycle == true { draw_sprite(spRecycleIcon, 0, x + 30, y + 5); }
	if undying == true && deathCount == 0 { draw_sprite(spUndyingIcon, 0, x + 30, y + 5); }
	if energize == true && attacks > 0 { draw_sprite(spEnergyIcon, 0, x + 30, y + 5); }
	if healer == true && healCount > 0 && attacks > 0 { draw_sprite(spHealerIcon, 0, x + 30, y + 5); }
	if ranged == true { draw_sprite(spRangedIcon, 0, x + 30, y + 5); }
	if energyDrain == true && attacks > 0 { draw_sprite(spHealerIconEn, 0, x + 30, y + 5); }
}
else if target == true
{
	//Draw AV
	if commander == false { draw_sprite(spAttackIcon, 0, x - 15, y + 35); }
	else { draw_sprite(spCommander, 0, x - 15, y + 35); }
	if AV == BAV
	{
		if pController.command == false { draw_text(x - 15, y + 25, AV); }
		else
		{
			if commander == true
			{
				draw_set_color($32F1FF); //Gold
				draw_text(x - 15, y + 25, AV);
				draw_set_color(c_white);
			}
			else
			{
				draw_set_color($FFF765); //Blue Lite
				draw_text(x - 15, y + 25, AV);
				draw_set_color(c_white);
			}
		}
	}
	else if AV > BAV
	{
		if commander == false
		{
			draw_set_color($54FF00); //Green
			draw_text(x - 15, y + 25, AV);
			draw_set_color(c_white);
		}
		else
		{
			draw_set_color($F0AE00); //Blue
			draw_text(x - 15, y + 25, AV);
			draw_set_color(c_white);
		}
	}
	else if AV < BAV
	{
		draw_set_color($1811FF); //Red
		draw_text(x - 15, y + 25, AV);
		draw_set_color(c_white);
	}

	//Draw HV
	if commander == false { draw_sprite(spHealthIcon, 0, x + 15, y + 35); }
	else { draw_sprite(spCommanderHealth, 0, x + 15, y + 35); }
	if HV == BHV
	{
		if pController.command == false { draw_text(x + 15, y + 25, HV); }
		else
		{
			if commander == true
			{
				draw_set_color($32F1FF); //Gold
				draw_text(x + 15, y + 25, HV);
				draw_set_color(c_white);
			}
			else
			{
				draw_set_color($FFF765); //Blue Lite
				draw_text(x + 15, y + 25, HV);
				draw_set_color(c_white);
			}
		}
	}
	else if HV > BHV
	{
		if commander == false
		{
			draw_set_color($54FF00); //Green
			draw_text(x + 15, y + 25, HV);
			draw_set_color(c_white);
		}
		else
		{
			draw_set_color($F0AE00); //Blue
			draw_text(x + 15, y + 25, HV);
			draw_set_color(c_white);
		}
	}
	else if HV < BHV
	{
		draw_set_color(c_black);
		draw_text(x + 15, y + 25, HV);
		draw_set_color(c_white);
	}
	//Draw Special
	if armored == true { draw_sprite(spArmoredIcon, 0, x + 30, y + 5); }
	if flying == true { draw_sprite(spFlyingIcon, 0, x + 30, y + 5); }
	if slow == true { draw_sprite(spSlowIcon, 0, x + 30, y + 5); }
	if cripple == true { draw_sprite(spCrippleIcon, 0, x + 30, y + 5); }
	if wound == true { draw_sprite(spWoundIcon, 0, x + 30, y + 5); }
	if frenzy == true { draw_sprite(spFrenzyIcon, 0, x + 30, y + 5); }
	if doubleStrike == true { draw_sprite(spDoubleStrikeIcon, 0, x + 30, y + 5); }
	if vampirism == true { draw_sprite(spVampirismIcon, 0, x + 30, y + 5); }
	if recycle == true { draw_sprite(spRecycleIcon, 0, x + 30, y + 5); }
	if undying == true && deathCount == 0 { draw_sprite(spUndyingIcon, 0, x + 30, y + 5); }
	if energize == true { draw_sprite(spEnergyIcon, 0, x + 30, y + 5); }
	if healer == true && healCount > 0 { draw_sprite(spHealerIcon, 0, x + 30, y + 5); }
	if ranged == true { draw_sprite(spRangedIcon, 0, x + 30, y + 5); }
	if energyDrain == true { draw_sprite(spHealerIconEn, 0, x + 30, y + 5); }
}

//Draw Moves
if obGameMaster.gameType == "MP"
{
	if pController == obGameMaster.activePlayer //Only on my player's turn
	{
		if moves > 0
		{
			if moves > 1
			{
				if moves == 2
				{
					draw_sprite(spMoveIcon, 0, x - 30, y + 5);
					draw_sprite(spMoveIcon, 0, x - 15, y + 5);
				}
				else if moves == 3
				{
					draw_sprite(spMoveIcon, 0, x - 45, y + 5);
					draw_sprite(spMoveIcon, 0, x - 30, y + 5);
					draw_sprite(spMoveIcon, 0, x - 15, y + 5);
				}
			}
			else
			{
				draw_sprite(spMoveIcon, 0, x - 30, y + 5);
			}
		}
	}
}
else
{
	if pController == obPlayer1 && obGameMaster.activePlayer == obPlayer1
	{
		if moves > 0
		{
			if moves > 1
			{
				if moves == 2
				{
					draw_sprite(spMoveIcon, 0, x - 30, y + 5);
					draw_sprite(spMoveIcon, 0, x - 15, y + 5);
				}
				else if moves == 3
				{
					draw_sprite(spMoveIcon, 0, x - 45, y + 5);
					draw_sprite(spMoveIcon, 0, x - 30, y + 5);
					draw_sprite(spMoveIcon, 0, x - 15, y + 5);
				}
			}
			else
			{
				draw_sprite(spMoveIcon, 0, x - 30, y + 5);
			}
		}
	}
}

//Spirit of the Forest
if BHV <= 0 && HV == 1 
{ 
	if obPlayer2.faction == obPlayer1.faction && pController == obPlayer2
	{
		image_alpha = 0.65;
		var col = c_purple; //Or any other color
		var hue = colour_get_hue(col);
		var sat = 85;
		var val = colour_get_value(col);
		image_blend = make_colour_hsv(hue,sat,val);
	}
	else
	{
		image_alpha = 0.65;
		var col = c_silver; //Or any other color
		var hue = colour_get_hue(col);
		var sat = colour_get_saturation(col);
		var val = colour_get_value(col);
		image_blend = make_colour_hsv(hue,sat,val);
	}
}
else
{
	if obPlayer2.faction == obPlayer1.faction && pController == obPlayer2
	{
		image_alpha = 1;
		var col = c_purple; //Or any other color
		var hue = colour_get_hue(col);
		var sat = 85;
		var val = colour_get_value(col);
		image_blend = make_colour_hsv(hue,sat,val);
	}
	else
	{
		image_alpha = 1;
		var col = c_white; //Or any other color
		var hue = colour_get_hue(col);
		var sat = colour_get_saturation(col);
		var val = colour_get_value(col);
		image_blend = make_colour_hsv(hue,sat,val);
	}
}
