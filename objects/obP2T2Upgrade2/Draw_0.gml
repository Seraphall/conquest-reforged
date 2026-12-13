if obPlayer2.T2BUp == false
{
	image_speed = 0;
	if obGameMaster.t1Up == true && obPlayer2.enAv >= 2 { image_index = 0; }
	else { image_index = 1; }
	draw_self();
	scT2Up2(obPlayer2.faction);
}