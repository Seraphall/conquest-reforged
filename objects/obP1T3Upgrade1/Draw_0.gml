if obPlayer1.T3AUp == false
{
	image_speed = 0;
	if obGameMaster.t1Up == true && obPlayer1.enAv >= 3 { image_index = 0; }
	else { image_index = 1; }
	draw_self();
	scT3Up1(obPlayer1.faction);
}