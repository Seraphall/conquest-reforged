if occupied == false
{
	terrain = "none";
	var coin = scRoll(1, 2);
	if coin == 1 
	{ 
		passable = true;
		scRandomPass(); 
	}
	else 
	{ 
		passable = false;
		scRandomImpass(); 
	}
}
