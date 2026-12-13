if obPlayer1.T3BUp == false
{
	if obPlayer1.enAv >= 3
	{
		sfx(snUpgrade);
		obPlayer1.T3BUp = true;
		obPlayer1.enAv -= 3;
		instance_destroy();
	}
	else sfx(snError, 0);
}