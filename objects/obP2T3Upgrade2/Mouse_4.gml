if obPlayer2.T3BUp == false
{
	if obPlayer2.enAv >= 3
	{
		sfx(snUpgrade);
		obPlayer2.T3BUp = true;
		obPlayer2.enAv -= 3;
		instance_destroy();
	}
	else sfx(snError, 0);
}