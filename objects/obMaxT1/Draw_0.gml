draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_text(x, y, string(obGameMaster.t1Limit));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y + 50, "Max T1");
		break;
	case "brazilian":
		draw_text(x, y + 50, "Máx. N1");
}
draw_set_color(c_white);
draw_set_valign(fa_top);



