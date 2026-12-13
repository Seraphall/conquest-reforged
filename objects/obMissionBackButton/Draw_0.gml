draw_self();
draw_set_font(fnMenu); //same look as the title screen's VS button
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y - 5, "Back");
		break;
	case "brazilian":
		draw_text(x, y - 5, "Voltar");
		break;
}