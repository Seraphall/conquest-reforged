// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scStatCheck(){
	switch (tileType)
	{
		case "forest":
			HV = BHV + 1;
			AV = BAV;
		break;
		
		case "mud":
			HV = BHV;
			if flying == false { AV = BAV - 1; }
			else { AV = BAV; } //Flyers ignore mud, but still lose bonuses from their last tile
		break;
		
		case "hills":
			HV = BHV;
			AV = BAV + 1;
		break;
		
		case "forhills":
			HV = BHV + 1;
			AV = BAV + 1;
		break;
		
		case "bog": //Bog only slows movement (see scMove), so reset to base stats
		case "none":
		default:
			HV = BHV;
			AV = BAV;
		break;
	}
}