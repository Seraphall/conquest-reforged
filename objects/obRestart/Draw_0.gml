var lang = obGameMaster.lang; //Normalized in obGameMaster Create
draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
switch (lang)
{
	case "english":
		draw_text(x, y - 5, "Restart");
		break;
	case "brazilian":
		draw_text(x, y - 5, "Reiniciar");
		break;
}