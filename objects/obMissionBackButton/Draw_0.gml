draw_self();
draw_set_font(fnMenu); //same look as the title screen's Hot Seat button
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y - 5, "Back");
		break;
	case "brazilian":
		scDrawText(x, y - 5, "Voltar");
		break;
}