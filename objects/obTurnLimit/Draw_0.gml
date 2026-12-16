draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		if turnsLimited == false { scDrawText(x, y - 50, "No"); }
		else { scDrawText(x, y - 50, "Yes"); }
		break;
	case "brazilian":
		if turnsLimited == false { scDrawText(x, y - 50, "Não"); }
		else { scDrawText(x, y - 50, "Sim"); }
		break;
}
draw_set_color(c_white);
scDrawText(x, y, string(obGameMaster.turnLimit));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Turn Limit");
		break;
	case "brazilian":
		scDrawText(x, y + 50, "Limite de Turno");
		break;	
}
draw_set_color(c_white);
draw_set_valign(fa_top);



