if obPlayer1.T2AUp == false
{
	image_speed = 0;
	if obGameMaster.t1Up == true && obPlayer1.enAv >= 2 { image_index = 0; }
	else { image_index = 1; }
	draw_self();
	scT2Up1(obPlayer1.faction);
}