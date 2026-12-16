var lang = obGameMaster.lang; //Normalized in obGameMaster Create
draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
switch (lang)
{
	case "english":
		scDrawText(x, y - 5, "Campaign");
		scDrawText(x, y + 50, "BETA");
		break;
	case "brazilian":
		scDrawText(x, y - 5, "Campanha");
		scDrawText(x, y + 50, "BETA");
		break;
}