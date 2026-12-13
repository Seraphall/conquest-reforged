if obPlayer1.T2AUp == false
{
	if obPlayer1.enAv >= 2
	{
		sfx(snUpgrade);
		obPlayer1.T2AUp = true;
		obPlayer1.enAv -= 2;
		instance_destroy();
	}
	else sfx(snError, 0);
}