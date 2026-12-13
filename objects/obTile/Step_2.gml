/// @desc Check for Player-Specific Occupancy (Campaign)
if occupying != noone
{
	switch (occupying.pController)
	{
		case obPlayer1:
			p1Occupy = true;
		break;
		
		case obPlayer2:
			p2Occupy = true;
		break;
	}
}
else 
{ 
	p1Occupy = false; 
	p2Occupy = false;	
}