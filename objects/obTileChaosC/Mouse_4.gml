if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0
{
	instance_change(obTilePass, false);
	terrain = "none";
	passable = "true";
	if obGameMaster.tileTheme == "none"
	{
	passSprite = irandom_range(1, 14);
	switch (passSprite)
		{
			case 1:
				sprite_index = spGrass;
				break;
			case 2:
				sprite_index = spGrass2;
				break;
			case 3:
				sprite_index = spDirt;
				break;
			case 4:
				sprite_index = spDirt2;
				break;
			case 5:
				sprite_index = spFaeland;
				break;
			case 6:
				sprite_index = spFaeland2;
				break;
			case 7:
				sprite_index = spSand;
				break;
			case 8:
				sprite_index = spSand2;
				break;
			case 9:
				sprite_index = spScorched;
				break;
			case 10:
				sprite_index = spScorched2;
				break;
			case 11:
				sprite_index = spSnow;
				break;
			case 12:
				sprite_index = spSnow2;
				break;
			case 13:
				sprite_index = spSwamp;
				break;
			case 14:
				sprite_index = spSwamp2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "grasslands"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spGrass;
				break;
			case 2:
				sprite_index = spGrass2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "snowy"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spSnow;
				break;
			case 2:
				sprite_index = spSnow2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "faeland"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spFaeland;
				break;
			case 2:
				sprite_index = spFaeland2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "desert"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spSand;
				break;
			case 2:
				sprite_index = spSand2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "dirt"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spDirt;
				break;
			case 2:
				sprite_index = spDirt2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "scorched"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spScorched;
				break;
			case 2:
				sprite_index = spScorched2;
				break;
		}
	}
	else if obGameMaster.tileTheme == "wasteland"
	{
		passSprite = irandom_range(1, 3);
		switch (passSprite)
		{
			case 1:
				sprite_index = spWasteland;
				break;
			case 2:
				sprite_index = spWasteland2;
				break;
			case 3:
				sprite_index = spWasteland3;
				break;
		}
	}
	else if obGameMaster.tileTheme == "swamp"
	{
		passSprite = irandom_range(1, 2);
		switch (passSprite)
		{
			case 1:
				sprite_index = spSwamp;
				break;
			case 2:
				sprite_index = spSwamp2;
				break;
		}
	}	
}
else
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		var unitDistance = scHexDistance(id, obGameMaster.activePlayer.selectedUnit);
		if passable == true
		{
			if occupied == false && occupier == noone && obGameMaster.activePlayer.selectedUnit.moves >= 1 && obGameMaster.activePlayer.selectedUnit.moving == false
			{
				if unitDistance <= 1
				{
					occupier = obGameMaster.activePlayer.selectedUnit;
					scMove();
				}
			}
		}
		else if passable == false && obGameMaster.activePlayer.selectedUnit.flying == true
		{
			if occupied == false && occupier == noone && obGameMaster.activePlayer.selectedUnit.moves >= 1 && obGameMaster.activePlayer.selectedUnit.moving == false
			{
				if unitDistance <= 1
				{
					occupier = obGameMaster.activePlayer.selectedUnit;
					scMove();
				}
			}
		}
	}
}