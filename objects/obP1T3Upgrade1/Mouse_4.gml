if obPlayer1.T3AUp == false
{
	if obPlayer1.enAv >= 3
	{
		sfx(snUpgrade);
		obPlayer1.T3AUp = true;
		obPlayer1.enAv -= 3;
		instance_destroy();
	}
	else sfx(snError, 0);
}