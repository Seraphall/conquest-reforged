draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		if suddenToggle == false { draw_text(x, y - 50, "No"); }
		else { draw_text(x, y - 50, "Yes"); }
		break;
	case "brazilian":
		if suddenToggle == false { draw_text(x, y - 50, "Não"); }
		else { draw_text(x, y - 50, "Sim"); }
		break;
}
draw_set_color(c_white);
draw_text(x, y, string(obGameMaster.suddenTurn));
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y + 50, "Sudden Death");
		break;
	case "brazilian":
		draw_text(x, y + 50, "Morte Súbita");
		break;	
}
draw_set_color(c_white);
draw_set_valign(fa_top);



