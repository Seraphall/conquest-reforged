draw_self();
draw_set_font(fnAudioButtons); //small grey button: the smaller font fits
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y, "Back");
		break;
	case "brazilian":
		draw_text(x, y, "Voltar");
		break;
}