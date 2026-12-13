draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
draw_text(x, y, "?");
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y + 50, "Random");
		break;
	case "brazilian":
		draw_text(x, y + 50, "Aleatório");
		break;
}
draw_set_valign(fa_top);
