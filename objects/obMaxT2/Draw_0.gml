draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
scDrawText(x, y, string(obGameMaster.t2Limit));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Max T2");
		break;
	case "brazilian":
		scDrawText(x, y + 50, "Máx. N2");
}
draw_set_color(c_white);
draw_set_valign(fa_top);



