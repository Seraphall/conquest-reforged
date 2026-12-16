if placement == "title" || placement == "menu" || placement == "end"
{ 
	sprite_index = spButton; 
}
else { sprite_index = spButtonSmall; }
draw_self();
if placement == "title" || placement == "menu" || placement == "end"
{ 
	draw_set_font(fnAudioButtons); 
}
else { draw_set_font(fnAudioButtons2); }
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
scDrawText(x, y, round(obGameMaster.bgmVol * 10));
draw_set_valign(fa_top);
if placement == "title" || placement == "menu" || placement == "end"
{
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawTextTransformed(x, y - 60, "BGM", 0.75, 0.75, 0);
			break;
		case "brazilian":
			scDrawTextTransformed(x, y - 60, "Fundo", 0.75, 0.75, 0);
			break;
	}
}
else
{
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawTextTransformed(x - 22, y - 15, "B", 0.5, 0.5, 0);
			scDrawTextTransformed(x - 22, y - 5, "G", 0.5, 0.5, 0);
			scDrawTextTransformed(x - 22, y + 5, "M", 0.5, 0.5, 0);
			break;
		case "brazilian":
			scDrawTextTransformed(x - 22, y - 5, "F", 0.5, 0.5, 0);
			break;
	}
}