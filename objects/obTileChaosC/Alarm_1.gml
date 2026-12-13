if occupied == false
{
	terrain = "none";
	var coin = choose(1, 2);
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
