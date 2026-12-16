//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	if passable == "false" { draw_sprite(spX, 0, x, y); }
	else
	{
		draw_set_font(fnGame);
		switch (terrain)
		{
			case "forest":
				draw_sprite(spHealthIcon, 0, x, y);
				break;
			case "hills":
				draw_sprite(spAttackIcon, 0, x, y);
				break;
			case "forhills":
				draw_sprite(spHealthIcon, 0, x - 10, y);
				draw_sprite(spAttackIcon, 0, x + 10, y);
				break;
			case "mud":
				draw_sprite(spAttackIconG, 0, x, y);
				break;
			case "bog":
				draw_sprite(spMoveIconG, 0, x, y);
				break;
		}
	}
}

//*DEBUG* - Check tile distances in relation to selected unit
/*if obGameMaster.activePlayer.selectedUnit != noone
{
	obDist = distance_to_object(obGameMaster.activePlayer.selectedUnit);
	scDrawText(x, y, obDist);
}*/

//*DEBUG* - Check tile occupancy
/*if occupied == true
{
	scDrawText(x, y, "Occupied");
}
else
{
	scDrawText(x, y, "Unoccupied");
}*/