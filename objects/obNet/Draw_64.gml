/// @desc Online button and status screens
var _w = display_get_gui_width(), _h = display_get_gui_height();
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(fnMenu);
draw_set_color(c_white);
draw_set_alpha(1);
switch (state)
{
	case "off":
		if room == rmTitleScreen && obGameMaster.confirmAction == "none" //hidden under the quit/restart question
		{
			draw_sprite(spVS, 0, 640, 960);
			scDrawText(640, 955, (obGameMaster.lang == "brazilian") ? "vs IA" : "vs AI");
			draw_sprite(spVS, 0, 800, 864);
			scDrawText(800, 859, scNetText("button")); //where Hot Seat used to be (Hot Seat is at 960,960)
			draw_sprite(spVS, 0, 1280, 960);
			scDrawText(1280, 955, scNetText("lanButton"));
		}
		break;
	case "creating": case "hosting": case "joining": case "waiting": case "lost": case "nosteam": case "lanmenu":
		draw_set_alpha(0.85);
		draw_set_color(c_black);
		draw_rectangle(0, 0, _w, _h, false);
		draw_set_alpha(1);
		draw_set_color(c_white);
		var _main = (state == "lost") ? scNetText(lostWhy) : scNetText(state);
		if state == "hosting" && transport == "lan" { _main = scNetText("lanhosting"); }
		var _sub = (state == "lost" || state == "nosteam") ? scNetText("back") : scNetText("cancel");
		scDrawTextExtTransformed(_w / 2, _h / 2 - 30, _main, -1, 1400, 0.7, 0.7, 0);
		scDrawTextTransformed(_w / 2, _h / 2 + 60, _sub, 0.5, 0.5, 0);
		break;
	case "setup":
		if scNetHostWaitingPick()
		{
			draw_set_alpha(0.85);
			draw_set_color(c_black);
			draw_rectangle(0, 0, _w, _h, false);
			draw_set_alpha(1);
			draw_set_color(c_white);
			scDrawTextExtTransformed(_w / 2, _h / 2, scNetText("theirPick"), -1, 1400, 0.7, 0.7, 0);
		}
		break;
	case "match":
		if obGameMaster.turnNumber > 0 && obGameMaster.activePlayer != obGameMaster.localPlayer
		{
			scDrawTextTransformed(_w / 2, 40, scNetText("theirTurn"), 0.6, 0.6, 0);
		}
		break;
}
draw_set_valign(fa_top);