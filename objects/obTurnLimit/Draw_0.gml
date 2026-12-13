draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		if turnsLimited == false { draw_text(x, y - 50, "No"); }
		else { draw_text(x, y - 50, "Yes"); }
		break;
	case "brazilian":
		if turnsLimited == false { draw_text(x, y - 50, "Não"); }
		else { draw_text(x, y - 50, "Sim"); }
		break;
}
draw_set_color(c_white);
draw_text(x, y, string(obGameMaster.turnLimit));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y + 50, "Turn Limit");
		break;
	case "brazilian":
		draw_text(x, y + 50, "Limite de Turno");
		break;	
}
draw_set_color(c_white);
draw_set_valign(fa_top);



