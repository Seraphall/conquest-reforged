draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_sprite_ext(spEnergyIcon, 0, x - 40, y - 55, 2, 2, 0, c_white, 1);
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x + 20, y - 55, "/turn");
		break;
	case "brazilian":
		scDrawText(x + 20, y - 55, "/turno");
		break;
}
draw_set_color(c_white);
scDrawText(x, y, string(obGameMaster.pCharge));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Charge");
		break;
	case "brazilian":
	scDrawText(x, y + 50, "Carga");
		break;
}
draw_set_color(c_white);
draw_set_valign(fa_top);



