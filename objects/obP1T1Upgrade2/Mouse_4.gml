if obPlayer1.T1BUp == false
{
	if obPlayer1.enAv >= 1
	{
		sfx(snUpgrade);
		obPlayer1.T1BUp = true;
		obPlayer1.enAv -= 1;
		instance_destroy();
	}
	else sfx(snError, 0);
}
