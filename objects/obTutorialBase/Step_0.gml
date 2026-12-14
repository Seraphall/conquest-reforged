/// @desc Health, and fall at 0 HV
event_inherited();
LHV = clamp(MHV - HV, 0, MHV);
if HV <= 0 && dead == false
{
	dead = true;
	image_alpha = 0.5; //the lesson's coach takes it from here
}
