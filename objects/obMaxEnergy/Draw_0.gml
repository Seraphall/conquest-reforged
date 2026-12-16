draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_sprite_ext(spEnergyIcon, 0, x, y - 55, 2, 2, 0, c_white, 1);
scDrawText(x, y, string(obGameMaster.pEnergy));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Energy");
		break;
	case "brazilian":
		scDrawText(x, y + 50, "Energia");
		break;
}
draw_set_color(c_white);
draw_set_valign(fa_top);



