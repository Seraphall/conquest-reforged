// Inherit the parent event
event_inherited();
//Turn Timers
/*
draw_text(x - 10, y, myTurn);
draw_text(x + 10, y, obNPCTurnTracker.actionTurn);
draw_text(x, y + 20, obNPCTurnTracker.alarm[0]);
*/

if battler == true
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