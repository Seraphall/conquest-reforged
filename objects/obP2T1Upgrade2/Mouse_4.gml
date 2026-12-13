if obPlayer2.T1BUp == false
{
	if obPlayer2.enAv >= 1
	{
		sfx(snUpgrade);
		obPlayer2.T1BUp = true;
		obPlayer2.enAv -= 1;
		instance_destroy();
	}
	else sfx(snError, 0);
}