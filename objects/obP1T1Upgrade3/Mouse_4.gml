if obPlayer1.T1CUp == false
{
	if obPlayer1.enAv >= 1
	{
		sfx(snUpgrade);
		obPlayer1.T1CUp = true;
		obPlayer1.enAv -= 1;
		instance_destroy();
	}
	else sfx(snError, 0);
}