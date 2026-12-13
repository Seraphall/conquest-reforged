if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0
{
	if terrain == "none"
	{
		terrain = "forest";
		if obGameMaster.tileTheme == "none"
		{
			passSprite = irandom_range(1, 18)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForest;
					break;
				case 2:
					sprite_index = spForest2;
					break;
				case 3:
					sprite_index = spForest3;
					break;
				case 4:
					sprite_index = spForest4;
					break;
				case 5:
					sprite_index = spForest5;
					break;
				case 6:
					sprite_index = spForest6;
					break;
				case 7:
					sprite_index = spForest7;
					break;
				case 8:
					sprite_index = spForest8;
					break;
				case 9:
					sprite_index = spForest9;
					break;
				case 10:
					sprite_index = spForest10;
					break;
				case 11:
					sprite_index = spForest11;
					break;
				case 12:
					sprite_index = spForest12;
					break;
				case 13:
					sprite_index = spForest13;
					break;
				case 14:
					sprite_index = spForest14;
					break;
				case 15:
					sprite_index = spForest15;
					break;
				case 16:
					sprite_index = spForest16;
					break;
				case 17:
					sprite_index = spForest17;
					break;
				case 18:
					sprite_index = spForest18;
					break;
			}
		}
		else if obGameMaster.tileTheme == "grasslands"
		{
			passSprite = irandom_range(1, 6)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForest;
					break;
				case 2:
					sprite_index = spForest2;
					break;
				case 3:
					sprite_index = spForest6;
					break;
				case 4:
					sprite_index = spForest7;
					break;
				case 5:
					sprite_index = spForest9;
					break;
				case 6:
					sprite_index = spForest10;
					break;
			}
		}
		else if obGameMaster.tileTheme == "snowy"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForest3;
					break;
				case 2:
					sprite_index = spForest14;
					break;
			}
		}
		else if obGameMaster.tileTheme == "faeland"
		{
			passSprite = irandom_range(1, 3)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForest4;
					break;
				case 2:
					sprite_index = spForest5;
					break;
				case 3:
					sprite_index = spForest8;
					break;
			}
		}
		else if obGameMaster.tileTheme == "desert"
		{
			sprite_index = spForest13;
		}
		else if obGameMaster.tileTheme == "dirt"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForest11;
					break;
				case 2:
					sprite_index = spForest12;
					break;
			}
		}
		else if obGameMaster.tileTheme == "scorched"
		{
			sprite_index = spForest15;
		}
		else if obGameMaster.tileTheme == "wasteland"
		{
			sprite_index = spForest16;
		}
		else if obGameMaster.tileTheme == "swamp"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForest17;
					break;
				case 2:
					sprite_index = spForest18;
					break;
			}
		}
	}
	else if terrain == "forest"
	{
		terrain = "hills";
		if obGameMaster.tileTheme == "none"
		{
			passSprite = irandom_range(1, 13)
			switch (passSprite)
			{
				case 1:
					sprite_index = spHills;
					break;
				case 2:
					sprite_index = spHills2;
					break;
				case 3:
					sprite_index = spHills3;
					break;
				case 4:
					sprite_index = spHills4;
					break;
				case 5:
					sprite_index = spHills5;
					break;
				case 6:
					sprite_index = spHills6;
					break;
				case 7:
					sprite_index = spHills7;
					break;
				case 8:
					sprite_index = spHills8;
					break;
				case 9:
					sprite_index = spHills9;
					break;
				case 10:
					sprite_index = spHills10;
					break;
				case 11:
					sprite_index = spHills11;
					break;
				case 12:
					sprite_index = spHills12;
					break;
				case 13:
					sprite_index = spHills13;
					break;
			}
		}
		else if obGameMaster.tileTheme == "grasslands"
		{
			passSprite = irandom_range(1, 3)
			switch (passSprite)
			{
				case 1:
					sprite_index = spHills;
					break;
				case 2:
					sprite_index = spHills2;
					break;
				case 3:
					sprite_index = spHills6;
					break;
			}
		}
		else if obGameMaster.tileTheme == "snowy"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spHills3;
					break;
				case 2:
					sprite_index = spHills7;
					break;
			}
		}
		else if obGameMaster.tileTheme == "faeland"
		{
			sprite_index = spHills8;
		}
		else if obGameMaster.tileTheme == "desert"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spHills4;
					break;
				case 2:
					sprite_index = spHills9;
					break;
			}
		}
		else if obGameMaster.tileTheme == "dirt"
		{
			sprite_index = spHills10;
		}
		else if obGameMaster.tileTheme == "scorched"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spHills11;
					break;
				case 2:
					sprite_index = spHills12;
					break;
			}
		}
		else if obGameMaster.tileTheme == "wasteland"
		{
			sprite_index = spHills5;
		}
		else if obGameMaster.tileTheme == "swamp"
		{
			sprite_index = spHills13;
		}
	}
	else if terrain == "hills"
	{
		terrain = "forhills";
		if obGameMaster.tileTheme == "none"
		{
			passSprite = irandom_range(1, 9)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForHills;
					break;
				case 2:
					sprite_index = spForHills2;
					break;
				case 3:
					sprite_index = spForHills3;
					break;
				case 4:
					sprite_index = spForHills4;
					break;
				case 5:
					sprite_index = spForHills5;
					break;
				case 6:
					sprite_index = spForHills6;
					break;
				case 7:
					sprite_index = spForHills7;
					break;
				case 8:
					sprite_index = spForHills8;
					break;
				case 9:
					sprite_index = spForHills9;
					break;
			}
		}
		else if obGameMaster.tileTheme == "grasslands"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spForHills;
					break;
				case 2:
					sprite_index = spForHills3;
					break;
			}
		}
		else if  obGameMaster.tileTheme == "snowy"
		{
			sprite_index = spForHills4;
		}
		else if  obGameMaster.tileTheme == "faeland"
		{
			sprite_index = spForHills5;
		}
		else if  obGameMaster.tileTheme == "desert"
		{
			sprite_index = spForHills7;
		}
		else if  obGameMaster.tileTheme == "dirt"
		{
			sprite_index = spForHills6;
		}
		else if  obGameMaster.tileTheme == "scorched"
		{
			sprite_index = spForHills8;
		}
		else if  obGameMaster.tileTheme == "wasteland"
		{
			sprite_index = spForHills2;
		}
		else if  obGameMaster.tileTheme == "swamp"
		{
			sprite_index = spForHills9;
		}
	}
	else if terrain == "forhills"
	{
		terrain = "mud";
		if obGameMaster.tileTheme == "none"
		{
			passSprite = irandom_range(1, 16)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud;
					break;
				case 2:
					sprite_index = spMud2;
					break;
				case 3:
					sprite_index = spMud3;
					break;
				case 4:
					sprite_index = spMud4;
					break;
				case 5:
					sprite_index = spMud5;
					break;
				case 6:
					sprite_index = spMud6;
					break;
				case 7:
					sprite_index = spMud7;
					break;
				case 8:
					sprite_index = spMud8;
					break;
				case 9:
					sprite_index = spMud9;
					break;
				case 10:
					sprite_index = spMud10;
					break;
				case 11:
					sprite_index = spMud11;
					break;
				case 12:
					sprite_index = spMud12;
					break;
				case 13:
					sprite_index = spMud13;
					break;
				case 14:
					sprite_index = spMud14;
					break;
				case 15:
					sprite_index = spMud15;
					break;
				case 16:
					sprite_index = spMud16;
					break;
			}
		}
		else if obGameMaster.tileTheme == "grasslands"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud3;
					break;
				case 2:
					sprite_index = spMud4;
					break;
			}
		}
		else if obGameMaster.tileTheme == "snowy"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud7;
					break;
				case 2:
					sprite_index = spMud8;
					break;
			}
		}
		else if obGameMaster.tileTheme == "faeland"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud5;
					break;
				case 2:
					sprite_index = spMud6;
					break;
			}
		}
		else if obGameMaster.tileTheme == "desert"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud9;
					break;
				case 2:
					sprite_index = spMud10;
					break;
			}
		}
		else if obGameMaster.tileTheme == "dirt"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud;
					break;
				case 2:
					sprite_index = spMud2;
					break;
			}
		}
		else if obGameMaster.tileTheme == "scorched"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud11;
					break;
				case 2:
					sprite_index = spMud12;
					break;
			}
		}
		else if obGameMaster.tileTheme == "wasteland"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud13;
					break;
				case 2:
					sprite_index = spMud14;
					break;
			}
		}
		else if obGameMaster.tileTheme == "swamp"
		{
			passSprite = irandom_range(1, 2)
			switch (passSprite)
			{
				case 1:
					sprite_index = spMud15;
					break;
				case 2:
					sprite_index = spMud16;
					break;
			}
		}	
	}
	else if terrain == "mud"
	{
		terrain = "bog";
		passSprite = irandom_range(1, 2)
		switch (passSprite)
		{
			case 1:
				sprite_index = spBog;
				break;
			case 2:
				sprite_index = spBog2;
				break;
		}	
	}
	else if terrain == "bog"
	{
		instance_change(obTileImpassC, false);
		terrain = "none";
		passable = "false";
		scRandomImpass();
	}
}
else
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		var unitDistance = scHexDistance(id, obGameMaster.activePlayer.selectedUnit);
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