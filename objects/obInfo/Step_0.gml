/// @desc
if roomType = "menu"
{
	x = 960;
	y = 335;
	sprite_index = spInfo;	
}
else if roomType = "game"
{
	x = 873;
	y = 850;
	sprite_index = spInfoSmall;
}
else if roomType = "showcase"
{
	x = 873;
	y = 840;
	sprite_index = spInfoSmall;	
}

if room == rmGameOver { instance_destroy(self); }






