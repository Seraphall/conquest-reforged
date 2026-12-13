if obPlayer1.T1CUp == false
{
	image_speed = 0;
	if obGameMaster.t1Up == true && obPlayer1.enAv >= 1 { image_index = 0; }
	else { image_index = 1; }
	draw_self();
	scT1Up3(obPlayer1.faction);
}