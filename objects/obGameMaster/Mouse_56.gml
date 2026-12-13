/// @desc Dismiss the "pass the controls" screen
//On release, so the click that dismisses it can't also act on the board, and only
//once the End Turn click itself has been let go (handoffReady, set in Step)
if handoff && handoffReady
{
	handoff = false;
	handoffReady = false;
}