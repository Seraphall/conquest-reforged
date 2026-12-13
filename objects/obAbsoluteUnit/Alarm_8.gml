/// @desc Receive Healing
if tileType != "forest" && tileType != "forhills"
{
	BHV += heal;
	if BHV > MHV { BHV = MHV; }
	HV += heal;
	if HV > MHV { HV = MHV; }
}
else if tileType == "forest" || tileType == "forhills"
{
	BHV += heal;
	if BHV > MHV { BHV = MHV; }
	HV += heal;
	if HV > (MHV + 1) { HV = (MHV + 1); }
}

heal = 0;








