draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_sprite_ext(spHealthIcon, 0, x, y - 55, 2, 2, 0, c_white, 1);
scDrawText(x, y, string(obGameMaster.pHealth));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Health");
		break;
	case "brazilian":
		scDrawText(x, y + 50, "Saúde");
		break;
}
draw_set_color(c_white);
draw_set_valign(fa_top);



