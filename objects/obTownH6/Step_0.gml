/// @desc Fallen: you lose the level
if HV <= 0 && dead == false
{
	dead = true;
	scMatchEnd("P2", "campaignLoss", "gameover", 30); //the banner, then the game over screen
}