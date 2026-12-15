if scMenuLocked() { exit; } //Online: waiting on the other player
if picking { exit; } //(the lesson list handles its own clicks, see Step)
sfx(snTwinkle);
//First time: straight into lesson 1. Once you've finished a lesson: the lesson list
if scTutorialAnyDone()
{
	picking = true;
	depth = -10000; //drawn over the other title screen buttons
}
else { scTutorialStart(1); }
