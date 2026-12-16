/// @desc
draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 60, "RoE");
		break;
	case "brazilian":
		scDrawText(x, y + 60, "RdC");
		break;
}
draw_set_valign(fa_top);