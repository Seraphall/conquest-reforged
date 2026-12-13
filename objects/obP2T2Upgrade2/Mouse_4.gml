if obPlayer2.T2BUp == false
{
	if obPlayer2.enAv >= 2
	{
		sfx(snUpgrade);
		obPlayer2.T2BUp = true;
		obPlayer2.enAv -= 2;
		instance_destroy();
	}
	else sfx(snError, 0);
}