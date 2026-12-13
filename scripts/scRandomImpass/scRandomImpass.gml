// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scRandomImpass(){
	if obGameMaster.tileTheme == "none"
	{
		impassSprite = irandom_range(1, 28);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain5;
				break;
			case 6:
				sprite_index = spMountain6;
				break;
			case 7:
				sprite_index = spMountain7;
				break;
			case 8:
				sprite_index = spMountain8;
				break;
			case 9:
				sprite_index = spMountain9;
				break;
			case 10:
				sprite_index = spMountain10;
				break;
			case 11:
				sprite_index = spMountain11;
				break;
			case 12:
				sprite_index = spMountain12;
				break;
			case 13:
				sprite_index = spMountain13;
				break;
			case 14:
				sprite_index = spMountain14;
				break;
			case 15:
				sprite_index = spRocks;
				break;
			case 16:
				sprite_index = spRocks2;
				break;
			case 17:
				sprite_index = spRocks3;
				break;
			case 18:
				sprite_index = spRocks4;
				break;
			case 19:
				sprite_index = spRocks5;
				break;
			case 20:
				sprite_index = spRocks6;
				break;
			case 21:
				sprite_index = spRocks7;
				break;
			case 22:
				sprite_index = spRocks8;
				break;
			case 23:
				sprite_index = spRocks9;
				break;
			case 24:
				sprite_index = spWater;
				break;
			case 25:
				sprite_index = spIceWater;
				break;
			case 26:
				sprite_index = spMountain15;
				break;
			case 27:
				sprite_index = spMountain16;
				break;
			case 28:
				sprite_index = spMountain17;
				break;
		}
	}
	else if obGameMaster.tileTheme == "grasslands"
	{
		impassSprite = irandom_range(1, 12);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks;
				break;
			case 12:
				sprite_index = spWater;
				break;
		}
	}
	else if obGameMaster.tileTheme == "snowy"
	{
		impassSprite = irandom_range(1, 7);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain5;
				break;
			case 2:
				sprite_index = spMountain6;
				break;
			case 3:
				sprite_index = spMountain7;
				break;
			case 4:
				sprite_index = spMountain8;
				break;
			case 5:
				sprite_index = spRocks2;
				break;
			case 6:
				sprite_index = spWater;
				break;
			case 7:
				sprite_index = spIceWater;
				break;
		}
	}
	else if obGameMaster.tileTheme == "faeland"
	{
		impassSprite = irandom_range(1, 12);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks5;
				break;
			case 12:
				sprite_index = spWater;
				break;
		}
	}
	else if obGameMaster.tileTheme == "desert"
	{
		impassSprite = irandom_range(1, 12);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks6;
				break;
			case 12:
				sprite_index = spWater;
				break;
		}
	}
	else if obGameMaster.tileTheme == "dirt"
	{
		impassSprite = irandom_range(1, 12);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks7;
				break;
			case 12:
				sprite_index = spWater;
				break;
		}
	}
	else if obGameMaster.tileTheme == "scorched"
	{
		impassSprite = irandom_range(1, 13);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks3;
				break;
			case 12:
				sprite_index = spWater;
				break;
			case 13:
				sprite_index = spRocks4;
				break;
		}
	}
	else if obGameMaster.tileTheme == "wasteland"
	{
		impassSprite = irandom_range(1, 15);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks8;
				break;
			case 12:
				sprite_index = spWater;
				break;
			case 13:
				sprite_index = spMountain15;
				break;
			case 14:
				sprite_index = spMountain16;
				break;
			case 15:
				sprite_index = spMountain17;
				break;
		}
	}
	else if obGameMaster.tileTheme == "swamp"
	{
		impassSprite = irandom_range(1, 12);
		switch (impassSprite)
		{
			case 1:
				sprite_index = spMountain;
				break;
			case 2:
				sprite_index = spMountain2;
				break;
			case 3:
				sprite_index = spMountain3;
				break;
			case 4:
				sprite_index = spMountain4;
				break;
			case 5:
				sprite_index = spMountain9;
				break;
			case 6:
				sprite_index = spMountain10;
				break;
			case 7:
				sprite_index = spMountain11;
				break;
			case 8:
				sprite_index = spMountain12;
				break;
			case 9:
				sprite_index = spMountain13;
				break;
			case 10:
				sprite_index = spMountain14;
				break;
			case 11:
				sprite_index = spRocks9;
				break;
			case 12:
				sprite_index = spWater;
				break;
		}
	}
}