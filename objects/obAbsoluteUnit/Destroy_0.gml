//Give the unit's slot (and energy, if recycled) back to its side
if pController == obPlayer1 || pController == obPlayer2
{
	var _p = pController;
	if Tier = 1 { _p.T1Count--; }
	if Tier = 2 { _p.T2Count--; }
	if Tier = 3 { _p.T3Count--; }
	if commander == true { _p.command = false; }
	if recycle == true && !(scCampaignActive() && _p == obPlayer2) //(the campaign enemy has no energy to get back)
	{ 
		sfx(snEnergize, 0);
		_p.enAv++; 
	}
	if _p.selectedUnit == self { _p.selectedUnit = noone; }
}