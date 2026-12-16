draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
scDrawText(x, y, "?");
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Random");
		break;
	case "brazilian":
		scDrawText(x, y + 50, "Aleatório");
		break;
}
draw_set_valign(fa_top);
